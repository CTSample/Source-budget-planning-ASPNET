using System;
using System.Net;
using System.Net.Mail;
using System.Web.UI;
using ClosedXML.Excel;
using System.IO;
using System.Data.SqlClient;
using System.Data;



public partial class geraListaMatServ : System.Web.UI.Page
{
    
    protected void EnviarEmail(string caminhoArquivo)
    {
        try
        {
            MailMessage mail = new MailMessage();
                                                                          
            mail.From = new MailAddress("bancodeprecos@sabesp.com.br");
            mail.To.Add("lucas.neris@sabesp.com.br");
            mail.CC.Add("jcesarsilva@sabesp.com.br");
            mail.CC.Add("navieira@sabesp.com.br");
            mail.CC.Add("felippe.oliveira@sabesp.com.br");
            mail.CC.Add("ndantas.vizca@sabesp.com.br");

    
            mail.Subject = "Cadastro Material Serv";
            mail.Body = "Segue a lista de serviços para criação de código Material Serv, conforme reuniões anteriores e especificações do S/4HANA.";
            mail.IsBodyHtml = false;
            
            
            using (Attachment anexo = new Attachment(caminhoArquivo))
                {
                    if (File.Exists(caminhoArquivo))
                    {
                        mail.Attachments.Add(anexo);
                    }
            
                    using (SmtpClient smtp = new SmtpClient("smtp_interno.sabesp.com.br", 25))
                    {
                        smtp.Credentials = CredentialCache.DefaultNetworkCredentials;
                        smtp.Send(mail);
                    }
                }
                
            Response.Redirect("../sysorc_rece_disco_salva_arqunico.asp?erroSAP=S");

            
        }
        catch (Exception ex)
        {
            // Log ou tratamento
            throw ex;
        }
    }




    protected void Page_Load(object sender, EventArgs e)
    {            
        string connectionString = "Data Source=;Initial Catalog=;User ID=;Password=;";
        
        Server.ScriptTimeout = 3600; // 1 hora
        
        //string nomeArq = Request.QueryString["nomeArq"];
        //string nomeArq = "TesteEnvio3";
        
        string id_Licitacao = Request.QueryString["id_Licitacao"];
        string id_Licitante = Request.QueryString["id_Licitante"];
        string idSPO = Request.QueryString["idSPO"];
        
        string nomeArq = "MatServ_IDLic"+ idSPO + "_" + DateTime.Now.ToString("yyyyMMdd_HHmmss");
        

    //string query = @"listaSAPNaoExistente @id_Licitacao" ;
                                 
     using (SqlConnection conn = new SqlConnection(connectionString)){
     using (SqlCommand cmd = new SqlCommand("dbo.listaSAPNaoExistente", conn)){
                            
        cmd.CommandTimeout = 3600;
                             
        cmd.CommandType = CommandType.StoredProcedure;
        //cmd.Parameters.AddWithValue("@id_Licitacao", id_Licitacao);
        cmd.Parameters.Add("@id_Licitacao", SqlDbType.Int).Value = id_Licitacao;
        cmd.Parameters.Add("@id_Licitante", SqlDbType.Int).Value = id_Licitante;
        
     
     using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
        {
                    
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    using (var workbook = new XLWorkbook())
        {
            
        var worksheet = workbook.Worksheets.Add("CadMatServ"); 

            worksheet.Cell("A1").Value = "CodSPO";
            worksheet.Cell("B1").Value = "DescrCurta";
            worksheet.Cell("C1").Value = "DescrLonga";
            worksheet.Cell("D1").Value = "Unid";
            worksheet.Cell("E1").Value = "LCFORNEC";
            worksheet.Cell("F1").Value = "NBSFornec";
            worksheet.Cell("G1").Value = "CodSAPExistente";
            worksheet.Cell("H1").Value = "Classe_Avaliacao";
            worksheet.Cell("I1").Value = "Grupo_Mercadorias";
            worksheet.Cell("J1").Value = "DtEnvioAnterior";   //<<

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                    
            worksheet.Cell(i + 2, 1).Value = dt.Rows[i][3];
            worksheet.Cell(i + 2, 2).Value = dt.Rows[i][5];
            worksheet.Cell(i + 2, 3).Value = dt.Rows[i][6];
            worksheet.Cell(i + 2, 4).Value = dt.Rows[i][7];
            worksheet.Cell(i + 2, 5).Value = dt.Rows[i][8];
            worksheet.Cell(i + 2, 6).Value = dt.Rows[i][9];
            worksheet.Cell(i + 2, 7).Value = dt.Rows[i][10];
            worksheet.Cell(i + 2, 8).Value = dt.Rows[i][11];
            worksheet.Cell(i + 2, 9).Value = dt.Rows[i][12];
            worksheet.Cell(i + 2, 10).Value = dt.Rows[i][13];
            }
            
            workbook.SaveAs("E:\\Sistemas\\SPOHana\\download\\EnvioMatServ\\"+ nomeArq +".xlsx");
            
            }
        }
        }
        
        
            
            using (SqlCommand cmd2 = new SqlCommand("dbo.listaSAPNaoExistente_LOG", conn))
                {
                    cmd2.CommandType = CommandType.StoredProcedure;
                    
                    cmd2.CommandTimeout = 3600;
            
                    cmd2.Parameters.AddWithValue("@id_Licitacao", id_Licitacao);
                    cmd2.Parameters.Add("@id_Licitante", SqlDbType.Int).Value = id_Licitante;
            
                    conn.Open();
                    
                    int linhasAfetadas = cmd2.ExecuteNonQuery();
                }

            
            
        }
        
                //E-mail
                FileInfo fileInfo = new FileInfo("E:\\Sistemas\\SPOHana\\download\\EnvioMatServ\\"+ nomeArq +".xlsx");
                
                    if (fileInfo.Exists && fileInfo.Length > 0)
                    {
                        EnviarEmail("E:\\Sistemas\\SPOHana\\download\\EnvioMatServ\\"+ nomeArq +".xlsx");
                    }
                    //else
                    //{
                    //    throw new Exception("Arquivo não foi gerado corretamente.");
                    //}

        
        
    }
    
    
protected void btnDownload_Click(object sender, EventArgs e)
{
 string filePath = Server.MapPath("~/download/Xls/saida.xlsx");

 if (File.Exists(filePath))
 {
 Response.Clear();
 Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
 Response.AddHeader("Content-Disposition", "attachment; filename=saida.xlsx");
 Response.TransmitFile(filePath);
 Response.End();
 }
 else
 {
 // Mensagem de erro se o arquivo no existir
 lblMensagem.Text = "Arquivo no encontrado.";
 }
}

}
