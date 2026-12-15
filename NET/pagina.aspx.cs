using System;
using System.Web.UI;
using ClosedXML.Excel;
using System.IO;
using System.Data.SqlClient;
using System.Data;



public partial class pagina : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //string codUN = Request.QueryString["codUN"];
        string original = Request.QueryString["h"];
        string idLicita = original.Substring(6, original.Length - 6 - 7);

        //lblUsuario.Text = Session["codUN"].ToString();
        
        //if (Session["codun"] != null){
        //    lblUsuario.Text = Session["codun"].ToString();
        //}
        
        //if (codUN != null)
        //{
            //lblUsuario.Text = codUN.ToString();
            
        string connectionString = "Data Source=;Initial Catalog=;User ID=;Password=;";
          
        string codorc = "";
        string NRC = "";
        string objeto = "";
        string tipo = "";
        
        string query2 = @"select CodOrcamento, Titulo, RC_SiiS, TipoDocCompras from SysOrcLicitacao where id = @idLicita";
        
        using (SqlConnection conn2 = new SqlConnection(connectionString)){
            using (SqlCommand cmd2 = new SqlCommand(query2, conn2)){
            
                cmd2.Parameters.AddWithValue("@idLicita", idLicita);
            
             using (SqlDataAdapter adapter2 = new SqlDataAdapter(cmd2))
            {
                    
                    
                    DataTable dt2 = new DataTable();
                     adapter2.Fill(dt2);
                                                  
                    //objeto = dt2.Rows[0][0].ToString();
                    //objeto = dt2.Rows[0]["descricao"].ToString();
                    
                    if (dt2.Rows.Count > 0)
                    {
                        objeto = dt2.Rows[0]["Titulo"].ToString();
                        codorc = dt2.Rows[0]["CodOrcamento"].ToString();
                        NRC = dt2.Rows[0]["RC_SiiS"].ToString();
                        tipo = dt2.Rows[0]["TipoDocCompras"].ToString();
                    }
                    else
                    {
                         // Tratar o caso em que nenhum resultado foi encontrado
                         // Por exemplo:
                         objeto = "Orçamento não encontrado.";
                    }
   
        
                } 
            }     
        }
        

     /* string query = @"select nome, Descricao, codservico, nomeum, CAST(quant as money) as quant, CAST(precounitario as money) as precounitario, Generico, CodGrupo from (
                          select s.DescrSiiS as nome, s.Descricao, CAST(s.codservico as nvarchar(14)) as codservico, um.nome as nomeum, SUM(fs.coeficiente) as quant,
                          prc.precounitario, 'N' as Generico, '1' as CodGrupo
                          from orcamento orc, precoservico prc, frenteservico fs, servico s, unidademedida um
                          where (fs.codservico = prc.codservico) and (orc.codorcamento = fs.codorcamento) and
                          (orc.datai0 = prc.anomes) and (fs.codservico = s.codservico) and
                          (s.codunidademedida = um.codunidademedida) and (orc.codlicitacao = @idLicita2)
                          group by s.DescrSiiS, s.Descricao, s.codservico, um.nome, prc.precounitario
                          UNION
                          select s.nome, s.nome, CONCAT(s.codorcamento,'_',s.codservicoespecial) as codservico, um.nome as nomeum,SUM(fs.coeficiente) as quant, s.precounitario, 'S' as Generico, 'SERVESPSPO' as CodGrupo
                          from frenteservico fs, orcamento orc, servicoespecial s, unidademedida um
                          where (fs.codorcamento = orc.codorcamento) and (fs.codorcamento = s.codorcamento) and (fs.codservico = s.codservicoespecial) and
                          (s.codunidademedida = um.codunidademedida) and (orc.codlicitacao = @idLicita2)
                          group by s.nome, CONCAT(s.codorcamento,'_',s.codservicoespecial), um.nome, s.precounitario
                          ) Planilha
                          order by nome"; */

    string query = @"select nome, Descricao, codservico, nomeum, CAST(quant as money) as quant, CAST(precounitario as money) as precounitario, Generico, CodGrupo from 
                    (
                    select s.DescrSiiS as nome, s.DescrCompleta as Descricao, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, um.nome as nomeum, SUM(fs.coeficiente) as quant,
                    prc.precounitario, 'N' as Generico, '1' as CodGrupo
                    from orcamento orc
                    inner join banco.dbo.precoservico prc ON (orc.datai0 = prc.anomes)
                    inner join frenteservico fs ON (fs.CodServicoNovo = prc.codservico) and (orc.codorcamento = fs.codorcamento)
                    inner join banco.dbo.servicos s ON (fs.CodServicoNovo = s.codservico)
                    inner join unidademedida um ON (s.codunidademedida = um.codunidademedida)
                    where  (s.Status=2) and (s.Tipo_BE='1') and (orc.codlicitacao = @idLicita2)
                    group by s.DescrSiiS, s.DescrCompleta, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')), um.nome, prc.precounitario
                    UNION
                    select s.DescrSiiS, s.DescrCompleta, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, um.nome as nomeum,SUM(fs.coeficiente) as quant, p.precounitario, 
                    'N' as Generico, '1' as CodGrupo
                    from frenteservico fs
                    inner join orcamento orc ON (fs.codorcamento = orc.codorcamento)
                    inner join banco.dbo.servicos s ON (fs.CodServicoNovo = s.codservico)
                    inner join PrecoServicoEspecial p ON (fs.codorcamento = p.codorcamento) and (fs.CodServicoNovo = p.codservico)
                    inner join unidademedida um ON (s.codunidademedida = um.codunidademedida)
                    where  (s.Status=2) and (s.Tipo_BE='2') and (orc.codlicitacao = @idLicita2)
                    group by s.DescrSiiS, s.DescrCompleta, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')), um.nome, p.precounitario
                    ) Planilha
                    order by nome";

     using (SqlConnection conn = new SqlConnection(connectionString)){
     using (SqlCommand cmd = new SqlCommand(query, conn)){
            cmd.Parameters.AddWithValue("@idLicita2", idLicita);
     using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
        {
                    
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    using (var workbook = new XLWorkbook())
        {
            
            //for (int i = 0; i < dt.Rows.Count; i++)
 //{
 //for (int j = 0; j < dt.Columns.Count; j++)
 //{
// worksheet.Cell(i + 2, j + 1).Value = dt.Rows[i][j];
 //}
 //}
            
            
            //var workbook = new XLWorkbook();
            var worksheet = workbook.Worksheets.Add("Mantis"); 

	    //Lista dos Grupos de Compras
	    //var celula = worksheet.Cell("F2");
	    worksheet.Cell("F2").SetDataValidation().List("GrupoCompras!A1:A11", true);
            
            worksheet.Cell("A1").Value = "Ligacao.Cabecalho";
            worksheet.Cell("B1").Value = "ALTERACAO";
            worksheet.Cell("C1").Value = "CANCELADO";
            worksheet.Cell("D1").Value = "CATEGORIA";
            worksheet.Cell("E1").Value = "DATACOLOCACAO";
            worksheet.Cell("F1").Value = "GRUPO_COMPRAS";
            worksheet.Cell("G1").Value = "LOGIN";
            worksheet.Cell("H1").Value = "OBSERVACAO";
            worksheet.Cell("I1").Value = "REQUISICAO";
            worksheet.Cell("J1").Value = "REQUISICAOCLIENTE";   //<<
            worksheet.Cell("K1").Value = "STATUS";
            worksheet.Cell("L1").Value = "TAGREQUISITANTE";
            worksheet.Cell("M1").Value = "TITULO";
            worksheet.Cell("N1").Value = "BORG.EMPRESA";
            //worksheet.Cell("N1").Value = "BORG.ORGANIZACAO_COMPRAS";
            worksheet.Cell("O1").Value = "BORG.ORGANIZAODECOMPRAS";
            
            worksheet.Cell("A2").Value = "1";
            worksheet.Cell("B2").Value = "N";
            worksheet.Cell("C2").Value = "N";
            worksheet.Cell("D2").Value = tipo;
            worksheet.Cell("E2").Value = "";
            worksheet.Cell("F2").Value = "";
            worksheet.Cell("G2").Value = "";
            worksheet.Cell("H2").Value = "";
            worksheet.Cell("I2").Value = "";
            worksheet.Cell("J2").Value = codorc;
            worksheet.Cell("K2").Value = "0";
            worksheet.Cell("L2").Value = "";
            worksheet.Cell("M2").Value = objeto;
            worksheet.Cell("N2").Value = "";
            worksheet.Cell("O2").Value = "";
            
            var worksheet2 = workbook.Worksheets.Add("ItensRequisicao");  
            
            // Definindo as colunas como texto---------------------
            worksheet2.Column("F").Style.NumberFormat.Format = "@";
            worksheet2.Column("L").Style.NumberFormat.Format = "@";
            worksheet2.Column("U").Style.NumberFormat.Format = "@";
            
            worksheet2.Cell("A1").Value = "Ligacao.Cabecalho";
            worksheet2.Cell("B1").Value = "Ligacao.ItensRequisicao";
            worksheet2.Cell("C1").Value = "ALTERACAO";
            worksheet2.Cell("D1").Value = "CANCELADO";
            worksheet2.Cell("E1").Value = "CATEGORIACONTABIL";
            worksheet2.Cell("F1").Value = "CODIGO_GRUPO";
            worksheet2.Cell("G1").Value = "CODIGO_PRODUTO";
            worksheet2.Cell("H1").Value = "CODIGOPRODUTOCLIENTE";  //<<
            worksheet2.Cell("I1").Value = "COMPLEMENTO";
            worksheet2.Cell("J1").Value = "DESCRICAO";
            worksheet2.Cell("K1").Value = "GENERICO";
            worksheet2.Cell("L1").Value = "GRUPO_COMPRAS";
            worksheet2.Cell("M1").Value = "GRUPO_PRODUTO";  //<<
            worksheet2.Cell("N1").Value = "LOCALENTREGACLIENTE";
            worksheet2.Cell("O1").Value = "LOCALFATURAMENTOCLIENTE";
            //worksheet2.Cell("N1").Value = "NBM";
            worksheet2.Cell("P1").Value = "NUMEROITEM";
            worksheet2.Cell("Q1").Value = "PRAZOESTIMADO";
            worksheet2.Cell("R1").Value = "PRECOESTIMADO";
            worksheet2.Cell("S1").Value = "QUANTIDADE";
            worksheet2.Cell("T1").Value = "SERVICO";
            worksheet2.Cell("U1").Value = "UNIDADE";
            worksheet2.Cell("V1").Value = "BORG.CENTRO";
            worksheet2.Cell("W1").Value = "ATRIB_AREAREQUISITANTE";
            
            for (int i = 0; i < dt.Rows.Count; i++)
 {
                    
                    //worksheet2.Cell(i + 1, 2).Value = dt.Rows[i][0];
                    worksheet2.Cell(i + 2, 1).Value = 1;
                    worksheet2.Cell(i + 2, 2).Value = i+1;
                    worksheet2.Cell(i + 2, 3).Value = "N";
                    worksheet2.Cell(i + 2, 4).Value = "N";
                    worksheet2.Cell(i + 2, 5).Value = "";
                    //worksheet2.Cell(i + 2, 6).Value = dt.Rows[i][7];  //Cod. Grupo - 1 ou SERVESPSPO
                    worksheet2.Cell(i + 2, 6).Value = "";   //27/03/26 - Mayris disse para deixar vazio

                    worksheet2.Cell(i + 2, 7).Style.NumberFormat.Format = "@";
                    //worksheet2.Cell(i + 2, 8).Style.NumberFormat.Format = "@";

                    worksheet2.Cell(i + 2, 7).Value = "SPO_" + dt.Rows[i][2];  //N. Preço
                    //worksheet2.Cell(i + 2, 8).Value = dt.Rows[i][2];  //N. Preço - Repete o n do preço, mudaram o template sem avisar
                    worksheet2.Cell(i + 2, 8).Value = ""; //27/03/26 - Mayris disse para deixar vazio
                    worksheet2.Cell(i + 2, 9).Value = dt.Rows[i][1];  //Descr completa
                    worksheet2.Cell(i + 2, 10).Value = dt.Rows[i][0];  //Descr SAP
                    worksheet2.Cell(i + 2, 11).Value = dt.Rows[i][6];  //Banco/Especial
                    worksheet2.Cell(i + 2, 12).Value = "";
                    worksheet2.Cell(i + 2, 13).Value = "";
                    worksheet2.Cell(i + 2, 14).Value = "";
                    worksheet2.Cell(i + 2, 15).Value = "";
                    worksheet2.Cell(i + 2, 16).Value = i+1;
                    worksheet2.Cell(i + 2, 17).Value = "";
                    worksheet2.Cell(i + 2, 18).Value = dt.Rows[i][5];  //Preço unit
                    worksheet2.Cell(i + 2, 19).Value = dt.Rows[i][4];  //Quantidade (soma)
                    worksheet2.Cell(i + 2, 20).Value = "S";
                    worksheet2.Cell(i + 2, 21).Value = dt.Rows[i][3];  //Unid medida
                    worksheet2.Cell(i + 2, 22).Value = "";
                    worksheet2.Cell(i + 2, 23).Value = "";
                    
 //for (int j = 0; j < dt.Columns.Count; j++)
 //{
// worksheet.Cell(i + 2, j + 1).Value = dt.Rows[i][j];
 //}
 }
            
            var worksheet3 = workbook.Worksheets.Add("ItensRequisicao.ObjetosCusto");  
            worksheet3.Cell("A1").Value = "Ligacao.ItensRequisicao";
            worksheet3.Cell("B1").Value = "CENTROCUSTO";
            worksheet3.Cell("C1").Value = "CONTARAZAO";
            //worksheet3.Cell("D1").Value = "DEPARTAMENTO";
            worksheet3.Cell("D1").Value = "DIAGRAMAREDE";
            worksheet3.Cell("E1").Value = "IMOBILIZADO";
            worksheet3.Cell("F1").Value = "ORDEM";
            worksheet3.Cell("G1").Value = "OS";
            worksheet3.Cell("H1").Value = "PEP";
            worksheet3.Cell("I1").Value = "PROJETO";
            worksheet3.Cell("J1").Value = "QTD_PERC";
            worksheet3.Cell("K1").Value = "QUANTIDADE";
            worksheet3.Cell("L1").Value = "SUBNR";
            worksheet3.Cell("M1").Value = "VALOR";
            
            for (int i = 0; i < dt.Rows.Count; i++)
 {
                    //worksheet2.Cell(i + 1, 2).Value = dt.Rows[i][0];
                    worksheet3.Cell(i + 2, 1).Value = i+1;
                    worksheet3.Cell(i + 2, 2).Value = "";
                    worksheet3.Cell(i + 2, 3).Value = "";
                    //worksheet3.Cell(i + 2, 4).Value = "";
                    worksheet3.Cell(i + 2, 4).Value = "";
                    worksheet3.Cell(i + 2, 5).Value = "";
                    worksheet3.Cell(i + 2, 6).Value = "";
                    worksheet3.Cell(i + 2, 7).Value = "";
                    worksheet3.Cell(i + 2, 8).Value = "";
                    worksheet3.Cell(i + 2, 9).Value = "";
                    worksheet3.Cell(i + 2, 10).Value = "100";
                    worksheet3.Cell(i + 2, 11).Value = dt.Rows[i][4];  //Quantidade (soma)
                    worksheet3.Cell(i + 2, 12).Value = "";
                    worksheet3.Cell(i + 2, 13).Value = dt.Rows[i][5];  //Preço unit
                }


	    var worksheet4 = workbook.Worksheets.Add("GrupoCompras"); 
            
        //worksheet4.Cell("A1").Value = "SAM - MRO";
	    //worksheet4.Cell("A2").Value = "SAS - Adm, Marketing";
	    //worksheet4.Cell("A3").Value = "SEH - Hidrometros e outros";
	    //worksheet4.Cell("A4").Value = "SEQ - Quimicos e tubos";
	    //worksheet4.Cell("A5").Value = "SOC - Servicos operacionais";
	    //worksheet4.Cell("A6").Value = "SOL - Obras lineares";
	    //worksheet4.Cell("A7").Value = "SOS - Outros servicos";
	    //worksheet4.Cell("A8").Value = "SOT - Obras Localizadas";
	    //worksheet4.Cell("A9").Value = "SSA - Compras Ageis";
	    //worksheet4.Cell("A10").Value = "SSF - Facilities";
	    //worksheet4.Cell("A11").Value = "SST - Ti e Atendimento";
        
        worksheet4.Cell("A1").Value = "SAM";
	    worksheet4.Cell("A2").Value = "SAS";
	    worksheet4.Cell("A3").Value = "SEH";
	    worksheet4.Cell("A4").Value = "SEQ";
	    worksheet4.Cell("A5").Value = "SOC";
	    worksheet4.Cell("A6").Value = "SOL";
	    worksheet4.Cell("A7").Value = "SOS";
	    worksheet4.Cell("A8").Value = "SOT";
	    worksheet4.Cell("A9").Value = "SSA";
	    worksheet4.Cell("A10").Value = "SSF";
	    worksheet4.Cell("A11").Value = "SST";

	    worksheet4.Visibility = XLWorksheetVisibility.Hidden;

            
            workbook.SaveAs("E:\\Sistemas\\SPOHana\\download\\Xls\\"+ codorc +".xlsx");
            
            }
        }
        }
        }
        
        string filePath = Server.MapPath("~/download/Xls/"+ codorc +".xlsx");

        if (File.Exists(filePath))
        {
        Response.Clear();
        Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        Response.AddHeader("Content-Disposition", "attachment; filename="+ codorc +".xlsx");
        Response.TransmitFile(filePath);
        Response.End();
        }
        else
        {
        // Mensagem de erro se o arquivo no existir
        lblMensagem.Text = "Arquivo no encontrado.";
        }
                                                      
            
            
        //}
        //else
        //{
            //lblUsuario.Text = "Sessão não encontrada.";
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
