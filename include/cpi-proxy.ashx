<%@ WebHandler Language="C#" Class="CpiProxy" %>
using System;
using System.IO;
using System.Net;
using System.Text;
using System.Web;

public class CpiProxy : IHttpHandler
{
    private readonly StringBuilder _log = new StringBuilder();

    private void Log(string step, string detail = "")
    {
        var line = DateTime.Now.ToString("HH:mm:ss.fff") + " | " + step;
        if (!string.IsNullOrEmpty(detail))
            line += " | " + detail;
        _log.AppendLine(line);
    }

    public void ProcessRequest(HttpContext context)
    {
        context.Response.Buffer = true;
        context.Response.ContentType = "text/html; charset=utf-8";

        ServicePointManager.ServerCertificateValidationCallback = (s, cert, chain, err) => true;
        ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls;

        Log("ProcessRequest", "inicio | method=" + context.Request.HttpMethod);

        if (context.Request.HttpMethod != "POST")
        {
            Log("ProcessRequest", "ERRO: metodo invalido");
            FlushLog(context);
            context.Response.StatusCode = 405;
            return;
        }

        string targetUrl    = context.Request.Form["url"];
        string body         = context.Request.Form["body"];
        string basicUser    = context.Request.Form["basicUser"];
        string basicPass    = context.Request.Form["basicPass"];
        string clientId     = context.Request.Form["clientId"];
        string clientSecret = context.Request.Form["clientSecret"];

        Log("Params", "url=" + targetUrl + " | bodyLen=" + (body != null ? body.Length.ToString() : "0")
            + " | basicUser=" + basicUser + " | clientId=" + clientId);

        if (string.IsNullOrEmpty(targetUrl))
        {
            Log("Params", "ERRO: url vazia");
            FlushLog(context);
            context.Response.StatusCode = 400;
            return;
        }

        try
        {
            Log("HttpRequest", "criando HttpWebRequest");
            var req = (HttpWebRequest)WebRequest.Create(targetUrl);
            req.Method      = "POST";
            req.ContentType = "application/json; charset=utf-8";
            req.Accept      = "application/json";

            if (!string.IsNullOrEmpty(basicUser))
            {
                var credentials = Convert.ToBase64String(
                    Encoding.UTF8.GetBytes(basicUser + ":" + basicPass));
                req.Headers["Authorization"] = "Basic " + credentials;
                Log("HttpRequest", "Basic Auth adicionado");
            }

            if (!string.IsNullOrEmpty(clientId))
                req.Headers["clientid"] = clientId;
            if (!string.IsNullOrEmpty(clientSecret))
                req.Headers["clientsecret"] = clientSecret;

            byte[] bodyBytes = Encoding.UTF8.GetBytes(body ?? string.Empty);
            req.ContentLength = bodyBytes.Length;

            Log("HttpRequest", "escrevendo body...");
            using (var stream = req.GetRequestStream())
                stream.Write(bodyBytes, 0, bodyBytes.Length);

            Log("HttpRequest", "chamando GetResponse...");
            HttpWebResponse resp;
            try
            {
                resp = (HttpWebResponse)req.GetResponse();
            }
            catch (WebException wex)
            {
                if (wex.Response == null) throw;
                // Servidor retornou 4xx/5xx — ainda lemos o body
                resp = (HttpWebResponse)wex.Response;
            }

            Log("HttpRequest", "GetResponse concluido | status=" + (int)resp.StatusCode);

            string responseBody;
            using (var sr = new StreamReader(resp.GetResponseStream(), Encoding.UTF8))
                responseBody = sr.ReadToEnd();

            Log("HttpRequest", "responseBody lido | len=" + responseBody.Length);
            Log("ProcessRequest", "fim OK | status=" + (int)resp.StatusCode);

            context.Response.StatusCode = (int)resp.StatusCode;
            context.Response.AppendHeader("X-Proxy-Status", ((int)resp.StatusCode).ToString());
            context.Response.AppendHeader("X-Proxy-StatusText", resp.StatusDescription ?? string.Empty);

            FlushLog(context);
            context.Response.Write("<hr><pre>" + HttpUtility.HtmlEncode(responseBody) + "</pre>");
            resp.Close();
        }
        catch (Exception ex)
        {
            var inner = ex.InnerException != null ? " | inner: " + ex.InnerException.Message : "";
            Log("EXCEPTION", ex.GetType().Name + ": " + ex.Message + inner);
            context.Response.StatusCode = 500;
            FlushLog(context);
        }
    }

    private void FlushLog(HttpContext context)
    {
        context.Response.Write("<pre>" + HttpUtility.HtmlEncode(_log.ToString()) + "</pre>");
    }

    public bool IsReusable { get { return false; } }
}
