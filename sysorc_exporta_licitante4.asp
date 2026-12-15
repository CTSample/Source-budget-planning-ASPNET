<%

Server.ScriptTimeout=950000000
Response.Buffer = False

Response.ContentType = "application/vnd.ms-excel"
Response.AddHeader "Content-Disposition", "attachment; filename=LicXls_"& session("codusuario") &".xls"

CodLicita = Request("CodLicitacao")
CodLicitante = Request("CodLicitante")
%>

<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%conn.CommandTimeout=3050000%>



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

SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as"
      SQL = SQL & " codfrente, s.descrCompleta as descr, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, um.nome, Replace(fs.coeficiente,'.',',') as coeficiente, Replace(so.valor,'.',',') as valor, Replace(Round(fs.coeficiente*so.valor,2),'.',',') as total"
			SQL = SQL & " from frenteservico fs, banco.dbo.servicos s, banco.dbo.unidademedida um, sysorcorcamento so, orcamento orc"
			SQL = SQL & " where (fs.codorcamento = orc.codorcamento)" 
			SQL = SQL & " and (fs.codservicoNovo = s.codservico)" 
			SQL = SQL & " and (fs.codservicoNovo = so.codservicoNovo)" 
			SQL = SQL & " and (not s.codservico in (select se.codservico from precoservicoespecial se, orcamento orc, banco.dbo.servicos s where (se.codservico=s.codservico) and (se.codorcamento=orc.codorcamento) and (orc.codlicitacao=" & CodLicita & ")))"
			SQL = SQL & " and (fs.codfrente = so.codfrente)"
			SQL = SQL & " and (s.codunidademedida = um.codunidademedida)"
			SQL = SQL & " and (so.id_licitacao = orc.codlicitacao)"
			SQL = SQL & " and (so.id_licitacao = " & CodLicita & ")"
			SQL = SQL & " and (so.id_licitante = " & CodLicitante & ")"
		
			SQL = SQL & " UNION"
		
			SQL = SQL & " select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as"
			SQL = SQL & " codfrente, s.descrCompleta as descr, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, um.nome as nomeum," 
			SQL = SQL & " Replace(fs.coeficiente,'.',',') as quant, Replace(so.valor,'.',','), Replace((Round(fs.coeficiente*so.valor,2)),'.',',') as total"
			SQL = SQL & " from frenteservico fs, precoservicoespecial se, banco.dbo.unidademedida um, banco.dbo.servicos s, sysorcorcamento so, orcamento orc"
			SQL = SQL & " where (fs.codorcamento = se.codorcamento)"
            SQL = SQL & " and (se.codservico=s.codservico)"
			SQL = SQL & " and (se.codorcamento = orc.codorcamento)"
			SQL = SQL & " and (fs.codservicoNovo = se.codservico)"
			SQL = SQL & " and (fs.codservicoNovo = so.codservicoNovo)"
			SQL = SQL & " and (fs.codfrente = so.codfrente)"
			SQL = SQL & " and (s.codunidademedida = um.codunidademedida)"
			SQL = SQL & " and (so.id_licitacao = orc.codlicitacao)"       
			SQL = SQL & " and (so.id_licitacao = " & CodLicita & ")"
			SQL = SQL & " and (so.id_licitante = " & CodLicitante & ")"
		
			SQL = SQL & " UNION"
		
			SQL = SQL & " select Cast((CASE WHEN LEN(codfrente) < 8 THEN '0' ELSE '' END + Cast(codfrente as varchar(8))) as varchar(8)) as codfrente,nomefrente as nome,null,null,null,null,null"
			SQL = SQL & " from orcamentofrente orcf, orcamento orc"
			SQL = SQL & " where (orcf.codorcamento = orc.codorcamento) and (orc.codlicitacao = " & CodLicita & ")"
			SQL = SQL & " order by codfrente"
''conn.Execute("INSERT INTO OPENROWSET ('Microsoft.ACE.OLEDB.12.0', 'EXCEL 12.0;Database=E:\Sistemas\SPO\download\Xls\LicXls_" & session("codusuario") & ".xlsm','SELECT ITEM,ESPEC,NPRECO,UNID,QUANT,PUNIT,TOTAL FROM [Planilha$]')" & SQL) 
       
'-----------------------------set fs=nothing

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
''Response.Redirect("download/Xls/LicXls_"& session("codusuario") & ".xlsm?x=" & Now)

Set Rs=Server.CreateObject("ADODB.Recordset")
Set RS = CONN.Execute(SQL) 
%>

<table>
<%Do While (not RS.Eof)%>

        <tr>
            <td><%=RS("codfrente")%></td>
            <td><%=RS("descr")%></td>
            <td><%=RS("codservico")%></td>
            <td><%=RS("nome")%></td>
            <td><%=RS("coeficiente")%></td>
            <td><%=RS("valor")%></td>
            <td><%=RS("total")%></td>
            
        </tr>
<%
RS.MoveNext
Loop
%>
</table>

</body>
<html>