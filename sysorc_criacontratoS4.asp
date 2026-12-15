<%
'Option Explicit
Response.Charset = "utf-8"
Response.CodePage = 65001
Response.ContentType = "text/html; charset=utf-8"
%>
 
<!--#include file="include/utils.asp" -->
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

<%
conn.CommandTimeout =5000000
Server.ScriptTimeout=5000000
conn.CommandTimeout = 5000000

CodOrc = Request("CodOrc")
'CodOrc = 59973

Dim rsCab, rsPlan, sqlCab, sqlPlan, payloadJson
       
sqlCab = "EnviaSAPContratoCabecalho " & CodOrc
Set rsCab = Server.CreateObject("ADODB.Recordset")
Set rsCab = CONN.Execute(sqlCab)


sqlPlan = "EnviaSAPContratoPlanilha " & CodOrc
Set rsPlan = Server.CreateObject("ADODB.Recordset")
Set rsPlan = CONN.Execute(sqlPlan)


' Função simples para escapar strings em JSON
Function JsonEscape(ByVal s)
  If IsNull(s) Then s = ""
  s = CStr(s)
  s = Replace(s, "\", "\\")
  s = Replace(s, """", "\""")
  ' Normaliza quebras de linha para \n
  s = Replace(s, vbCrLf, "\n")
  s = Replace(s, vbCr, "\n")
  s = Replace(s, vbLf, "\n")
  ' Tab e outros (opcional)
  s = Replace(s, vbTab, "\t")
  JsonEscape = s
End Function





Dim firstItem : firstItem = True
Dim out

out = "{""Contrato"":{"

' Se houver registros, pegue cabeçalho da primeira linha
If Not rsCab.EOF Then
      Dim NumeroAcompanhamento, Fornecedor_cnpj, Tipo_doc_compras, Inicio_per_validade, Fim_da_validade
      NumeroAcompanhamento = rsCab("NumeroAcompanhamento")
      Fornecedor_cnpj      = rsCab("Fornecedor_cnpj")
      Tipo_doc_compras     = rsCab("Tipo_doc.compras")
      Inicio_per_validade  = rsCab("Inicio_per.validade")
      Fim_da_validade      = rsCab("Fim_da_validade")
    
      out = out & """Cabecalho"":{"
      out = out & """NumeroAcompanhamento"":""" & JsonEscape(NumeroAcompanhamento) & ""","
      out = out & """Fornecedor_cnpj"":"""      & JsonEscape(Fornecedor_cnpj) & ""","
      out = out & """Tipo_doc_compras"":"""     & JsonEscape(Tipo_doc_compras) & ""","
      out = out & """Inicio_per_validade"":"""  & JsonEscape(Inicio_per_validade) & ""","
      out = out & """Fim_da_validade"":"""      & JsonEscape(Fim_da_validade) & """"
      out = out & "},"
      

      Dim arr()
      Dim i
      ReDim arr(0)
      i = 0

    ' Se houver registros, pegue os dados da planilha
    If Not rsPlan.EOF Then
    
      'out = out & """ContratoItens"":{""Itens"":["
      
      out = out & """ContratoItens"":{""Itens"":"
      
      Do While Not rsPlan.EOF
      
        ReDim Preserve arr(i)
        
        'If Not firstItem Then out = out & ","
        'firstItem = False
    
        'out = out & "{"
        'out = out & """NumeroServico"":"""       & JsonEscape(rsPlan("NumeroServico")) & ""","
        'out = out & """Itemizacao"":"""          & JsonEscape(rsPlan("Itemizacao")) & ""","
        'out = out & """Material_nbs"":"""        & JsonEscape(rsPlan("Material_nbs")) & ""","
        'out = out & """Texto_breve"":"""         & JsonEscape(rsPlan("Texto_breve")) & ""","
        'out = out & """QuantidadePrevista"":"""  & JsonEscape(rsPlan("QuantidadePrevista")) & ""","
        'out = out & """UM_pedido"":"""           & JsonEscape(rsPlan("UM_pedido")) & ""","
        'out = out & """Preco_liq_pedido"":"""    & JsonEscape(rsPlan("Preco_liq.pedido")) & """"
        'out = out & "}"
        
        arr(i) = arr(i) & "{"
        arr(i) = arr(i) & """NumeroServico"":"""       & JsonEscape(rsPlan("NumeroServico")) & ""","
        arr(i) = arr(i) & """Itemizacao"":"""          & JsonEscape(rsPlan("Itemizacao")) & ""","
        arr(i) = arr(i) & """Material_nbs"":"""        & JsonEscape(rsPlan("Material_nbs")) & ""","
        arr(i) = arr(i) & """Texto_breve"":"""         & JsonEscape(rsPlan("Texto_breve")) & ""","
        arr(i) = arr(i) & """QuantidadePrevista"":"""  & JsonEscape(rsPlan("QuantidadePrevista")) & ""","
        arr(i) = arr(i) & """UM_pedido"":"""           & JsonEscape(rsPlan("UM_pedido")) & ""","
        arr(i) = arr(i) & """Preco_liq_pedido"":"""    & JsonEscape(rsPlan("Preco_liq.pedido")) & """"
        arr(i) = arr(i) & "}"
        
        i = i + 1
    
        rsPlan.MoveNext
      Loop
      
      out = out & "[" & Join(arr, ",") & "]"
      
      'out = out & "]}"  ' fecha ContratoItens
      
      out = out & "}"  ' fecha ContratoItens
      
    End If
End If

out = out & "}}"    ' fecha Contrato e raiz

rsCab.Close : Set rsCab = Nothing
rsPlan.Close : Set rsPlan = Nothing
conn.Close : Set conn = Nothing
%>

<%'=out%>


<%

' =======================
' Configurações do POST
' =======================
Const CPI_URL = "https://integration-prd.it-cpi008-rt.cfapps.br10.hana.ondemand.com/http/spo/s4/contract"
 
' Basic Auth (username/password)
Const BASIC_USER = "sb-7e4792f0-7cb5-4953-8458-f85b27506e94!b11040|it-rt-integration-prd!b106"
Const BASIC_PASS = "6c0f9768-374f-42ac-a6a0-d83515f34f53$Sf6m-MezYw6pz9STfaKoZYnL7ZCdOAPEvbRbQf6Vv4k="
 
' Headers adicionais (conforme seu exemplo)
Const HEADER_CLIENT_ID     = "sb-7e4792f0-7cb5-4953-8458-f85b27506e94!b11040|it-rt-integration-prd!b106"
Const HEADER_CLIENT_SECRET = "6c0f9768-374f-42ac-a6a0-d83515f34f53$Sf6m-MezYw6pz9STfaKoZYnL7ZCdOAPEvbRbQf6Vv4k="
 
' Ignorar erros do certificado SSL do SERVIDOR (somente homologação)
Const IGNORE_SSL_ERRORS = False  ' Em PRODUÇÃO, mude para False!
 
' =======================
' Certificado do Cliente (mTLS)
' =======================
' Formato WinHTTP: "LOCAL_MACHINE\MY\SUBJECT" [2](https://learn.microsoft.com/en-us/windows/win32/winhttp/iwinhttprequest-setclientcertificate)
' (Subject pode conter vírgulas e espaços sem problema)
'Const CLIENT_CERT = "LOCAL_MACHINE\MY\CN=*.sabesp.com.br, O=COMPANHIA DE SANEAMENTO BASICO DO ESTADO DE SÃO PAULO SABESP, S=São Paulo, C=BR"
Const CLIENT_CERT = "LOCAL_MACHINE\MY\*.sabesp.com.br"
'Const CLIENT_CERT = "LOCAL_MACHINE\MY\82D69373D4D3D9B287F220C4A251A6C95C66CE74"
 
' (Opcional) Só para exibir na tela
Const CLIENT_THUMBPRINT = "82D69373D4D3D9B287F220C4A251A6C95C66CE74"
Const CLIENT_NOTAFTER   = "09/04/2026 20:59:59"
 
' =======================
' Carrega payload                               
' =======================
Dim payloadPath, payload                        
'payloadPath = Server.MapPath("./payload.json")
'payload = ReadFileUtf8(payloadPath)
payload = out
'payload = "{"Contrato":{"Cabecalho":{"NumeroAcompanhamento":"59998","Fornecedor_cnpj":"43776517000180","Tipo_doc_compras":"ZCOM","Inicio_per_validade":"2026-02-04","Fim_da_validade":"2026-04-08"},"ContratoItens":{"Itens":[{"NumeroServico":"472501","Itemizacao":"01010101","Material_nbs":"101023530_000","Texto_breve":"CCE CER/PVC 150/200 ATE 2M S/REP  SF","QuantidadePrevista":"10","UM_pedido":"M","Preço_liq_pedido":"910,96"}]}}}"'
 
If Len(payload) = 0 Then
    Response.Write "<h2 style='color:#b00'>Erro</h2>"
    Response.Write "<p>Não foi possível ler o arquivo <code>payload.json</code>. Verifique o caminho e permissões.</p>"
    Response.End
End If
 
' Conta total de registros enviados (baseado no campo "NumeroServico")
Dim totalItens
totalItens = CountMatches(payload, """" & "NumeroServico" & """")

'---Response.Write "Tamanho JSON: " & Len(payload)
'---Response.End
 
' =======================
' Executa o POST (WinHTTP + mTLS)
' =======================
Dim result, msg, ok
Set result = HttpPostJson( _
    CPI_URL, _
    payload, _
    HEADER_CLIENT_ID, _
    HEADER_CLIENT_SECRET, _
    BASIC_USER, _
    BASIC_PASS, _
    IGNORE_SSL_ERRORS, _
    CLIENT_CERT _
)

'Response.Write "<h3>Status:</h3>"
'Response.Write result("Status")

'Response.Write "<h3>Body:</h3>"
'Response.Write "<pre>" & Server.HTMLEncode(result("Body")) & "</pre>"

'Response.End

 
ok = False
If result.Exists("Error") And result("Error") = True Then
    msg = "<strong>Falha ao chamar a API.</strong><br/>" & _
          "Err.Number=" & result("ErrNum") & " | " & Server.HTMLEncode(result("ErrDesc"))
 
    ' Dica rápida para o erro específico do mTLS:
    If CLng(result("ErrNum")) = -2147012852 Then
        msg = msg & "<br/><br/><strong>Dica:</strong> Esse erro indica que o servidor solicitou " & _
                    "certificado do cliente (mTLS). Verifique se o AppPool tem permissão na chave privada " & _
                    "do certificado e se o Subject do CLIENT_CERT está correto."
    End If
Else
    Dim status : status = CLng(result("Status"))
    If status >= 200 And status < 300 Then
        ok = True
        msg = "Planilha enviada com sucesso!"
    Else
        msg = "Houve um erro no envio da planilha! (" & status & ")"
    End If
End If
%>
 
<%
' =======================
' Saída HTML (pré-calcula valores que iriam no IIf)
' =======================
Dim cls, bodyText, headersText, sslTxt
 
If ok Then
    cls = "ok"
Else
    cls = "err"
End If
 
If result.Exists("Body") Then
    bodyText = CStr(result("Body"))
Else
    bodyText = ""
End If
 
If result.Exists("AllResponseHeaders") Then
    headersText = CStr(result("AllResponseHeaders"))
Else
    headersText = ""
End If
 
If IGNORE_SSL_ERRORS Then
    sslTxt = "IGNORANDO ERROS (homologação)"
Else
    sslTxt = "VALIDANDO"
End If
%>
<!doctype html>
<html lang="pt-br">
<head>
<meta charset="utf-8"/>
<title>SPO</title>
<style>
body{font-family:Segoe UI,Arial,sans-serif;margin:24px;}
pre{background:#f6f8fa;padding:12px;border:1px solid #e1e4e8;overflow:auto;max-height:450px;}
.ok{color:#0a6;}
.err{color:#b00;}
.small{color:#666;font-size:12px;}

#div1 {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 55%; 
        top: 90%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000; /* Faz com que fique sobre todos os elementos da página */
}

</style>
</head>
<body>


<%Session("menu") = "Lic"%>
    <!--#include file="_menu.asp"-->

    <div id="div1" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
        <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
          <tr>
            <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
            <td>&nbsp;<i>Aguarde...</i></td>
          </tr>
        </table>                            
    </div>
    
<div style="background-color:#fff;width: 60%;align:center;height: 70%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Contratações
        </div>
        
        
        <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
        <br><br><br>
        <div align="center">
            <h3 align="center"><b><%=msg%></b></h3>
        </div>
        
</div>
        

 
</body>
</html>



<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>

