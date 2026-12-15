<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000

Response.CharSet = "ISO-8859-1"
Response.CodePage = 28591

Session.LCID = 1046

Response.ContentType = "application/vnd.ms-excel"
Response.AddHeader "Content-Disposition", "attachment; filename=FaroXls_"& session("codusuario") &".xls"

CodLicita = Request("CodLicitacao")
CodLicitante = Request("CodLicitante")

%>


<html>
<title></title>
<body>



<%idLicita = CodLicita%>
<!--#include file="include/bloqueio_Licita.asp"-->

<%
'Cria o objeto para gerenciamento de arquivos
'-----------------------------Set fs=Server.CreateObject("Scripting.FileSystemObject")

'Copia o arquivo modelo para a pasta de download e sobrescreve se já existir 
'fs.CopyFile "E:\Sistemas\SPO\include\ModeloExp.xlsm","E:\Sistemas\SPO\download\Xls\LicXls_" & session("codusuario") & ".xlsm",true
'-----------------------------fs.CopyFile "E:\Sistemas\SPO\include\ModeloExp.xlsm","\\10.7.18.96\xls$\LicXls_" & session("codusuario") & ".xlsm",true
          
            SQL = "select * from ("
            SQL = SQL & " select so.Fonte, so.codfrente, Left(Right(CONCAT('0',so.CodFrente),8),2) as codfrente2, so.codservico, CAST(RIGHT(so.Databs,2)+2000 as nvarchar(4))+'/'+CAST(LEFT(so.Databs,2) as nvarchar(4)) as DB, orcF.NomeFrente, CONCAT(orcG.NomeFrente, ' - ',orcSG.NomeFrente) as GSG,"
            SQL = SQL & " se.CodServicoEspecial,se.Nome as descrserv, um.Nome as unid, so.Coeficiente, so.Custo, (so.Coeficiente * so.Custo) as CustoTotal, so.BDI, so.Valor, (so.Coeficiente * so.Valor) as ValorTotal"
            SQL = SQL & " from SysOrcOrcamento so"
            SQL = SQL & " inner join SysOrcLicitacao sl ON sl.Id=so.Id_Licitacao"
            SQL = SQL & " inner join ServicoEspecial se ON se.CodOrcamento=sl.CodOrcamento and so.CodServico=se.CodServicoEspecial"
            SQL = SQL & " inner join UnidadeMedida um ON se.CodUnidadeMedida=um.CodUnidadeMedida"
            SQL = SQL & " inner join OrcamentoFrente orcF ON sl.CodOrcamento=orcF.CodOrcamento and Right(CONCAT('0',orcF.CodFrente),8)=CONCAT(Left(Right(CONCAT('0',so.CodFrente),8),2),'000000')"
            SQL = SQL & " inner join OrcamentoFrente orcG ON sl.CodOrcamento=orcG.CodOrcamento and Right(CONCAT('0',orcG.CodFrente),8)=CONCAT(Left(Right(CONCAT('0',so.CodFrente),8),4),'0000')"
            SQL = SQL & " inner join OrcamentoFrente orcSG ON sl.CodOrcamento=orcSG.CodOrcamento and Right(CONCAT('0',orcSG.CodFrente),8)=CONCAT(Left(Right(CONCAT('0',so.CodFrente),8),6),'00')"
            'SQL = SQL & " where Id_Licitacao=" & CodLicita & " and Id_Licitante=" & CodLicitante
            SQL = SQL & " where Id_Licitacao=" & CodLicita & " and Id_Licitante=(select id from SysOrcLicitante where Id_Licitacao=" & CodLicita & " and status=2)"
             
            SQL = SQL & " UNION"
            
            SQL = SQL & " select so.Fonte, so.codfrente, Left(Right(CONCAT('0',so.CodFrente),8),2) as codfrente2, so.codservico, CAST(RIGHT(so.Databs,2)+2000 as nvarchar(4))+'/'+CAST(LEFT(so.Databs,2) as nvarchar(4)) as DB, orcF.NomeFrente, CONCAT(orcG.NomeFrente, ' - ',orcSG.NomeFrente) as GSG,"
            SQL = SQL & " se.CodServicoSiiS,se.DescrSiiS as descrserv, um.Nome as unid, so.Coeficiente, so.Custo, (so.Coeficiente * so.Custo) as CustoTotal, so.BDI, so.Valor, (so.Coeficiente * so.Valor) as ValorTotal"
            SQL = SQL & " from SysOrcOrcamento so"
            SQL = SQL & " inner join SysOrcLicitacao sl ON sl.Id=so.Id_Licitacao"
            SQL = SQL & " inner join Servico se ON so.CodServico=se.CodServico"
            SQL = SQL & " inner join UnidadeMedida um ON se.CodUnidadeMedida=um.CodUnidadeMedida"
            SQL = SQL & " inner join OrcamentoFrente orcF ON sl.CodOrcamento=orcF.CodOrcamento and Right(CONCAT('0',orcF.CodFrente),8)=CONCAT(Left(Right(CONCAT('0',so.CodFrente),8),2),'000000')"
            SQL = SQL & " inner join OrcamentoFrente orcG ON sl.CodOrcamento=orcG.CodOrcamento and Right(CONCAT('0',orcG.CodFrente),8)=CONCAT(Left(Right(CONCAT('0',so.CodFrente),8),4),'0000')"
            SQL = SQL & " inner join OrcamentoFrente orcSG ON sl.CodOrcamento=orcSG.CodOrcamento and Right(CONCAT('0',orcSG.CodFrente),8)=CONCAT(Left(Right(CONCAT('0',so.CodFrente),8),6),'00')"
            SQL = SQL & " where Id_Licitacao=" & CodLicita & " and Id_Licitante=(select id from SysOrcLicitante where Id_Licitacao=" & CodLicita & " and status=2)"
            
            SQL = SQL & " ) as FARO"
            SQL = SQL & " order by codfrente2, codservico"
            
            
'' response.write(SQL)
''conn.Execute("INSERT INTO OPENROWSET ('Microsoft.ACE.OLEDB.12.0', 'EXCEL 12.0;Database=E:\Sistemas\SPO\download\Xls\LicXls_" & session("codusuario") & ".xlsm','SELECT ITEM,ESPEC,NPRECO,UNID,QUANT,PUNIT,TOTAL FROM [Planilha$]')" & SQL) 
       
'-----------------------------set fs=nothing

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
''Response.Redirect("download/Xls/LicXls_"& session("codusuario") & ".xlsm?x=" & Now)

Set Rs=Server.CreateObject("ADODB.Recordset")
Set RS = CONN.Execute(SQL) 

Itemiz_txt1 = ""
Itemiz_Num1 = 1
Itemiz_Num2 = 1
%>

<table border="1">
<%Do While (not RS.Eof)%>

        <%
            if Itemiz_txt1 = "" then    
               Itemiz_txt1 = RS("codfrente2")           
               Itemiz_Num1 = 1
               Itemiz_Num2 = 1  
            elseif Itemiz_txt1 <> RS("codfrente2") then
               Itemiz_txt1 = RS("codfrente2") 
               Itemiz_Num1 = Itemiz_Num1 + 1
               Itemiz_Num2 = 1
            else
               Itemiz_Num2 = Itemiz_Num2 + 1 
            end if
        %>

        <tr>
            <td><%=RS("Fonte")%></td>
            <td><%=RS("DB")%></td>
            <td><%=Itemiz_Num1 & " - "%><%=RS("NomeFrente")%></td>
            <td><%=Itemiz_Num1 & "." & Itemiz_Num2 & " - "%><%=RS("GSG")%></td>
            <td><%=RS("Codservicoespecial")%></td>
            <td><%=RS("descrserv")%></td>
            <td><%=RS("unid")%></td>
            <td><%=RS("coeficiente")%></td>
            <td><%=RS("custo")%></td>
            <td><%=RS("custototal")%></td>
            <td><%=RS("bdi")%></td>
            <td><%=RS("valor")%></td>
            <td><%=RS("valortotal")%></td>    
        </tr>
<%
RS.MoveNext
Loop
%>
        <tr>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>
            <td>#FIM</td>  
        </tr>
</table>

</body>
<html>