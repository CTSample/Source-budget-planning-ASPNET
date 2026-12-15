<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
Server.ScriptTimeout=950000000
conn.CommandTimeout=950000000
%>

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 29/11/2012
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Exportação de planilha licitante
  '------------------------------------------------------------------------------------------------
  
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
Set fs=Server.CreateObject("Scripting.FileSystemObject")
on error resume next
'Copia o arquivo modelo para a pasta de download e sobrescreve se já existir 
'fs.CopyFile "E:\Sistemas\SPO\include\ModeloExp.xlsm","E:\Sistemas\SPO\download\Xls\LicXls_" & session("codusuario") & ".xlsm",true
fs.CopyFile "E:\Sistemas\SPO\include\ModeloExp.xlsm","\\10.7.18.96\xls$\LicXls_" & session("codusuario") & ".xlsm",true

'*** ITEM COM 12 CASAS ****SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 11 THEN '00' WHEN LEN(fs.codfrente) < 12 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 11 THEN '7' WHEN LEN(fs.codfrente) < 12 THEN '8' ELSE '9' END)) as varchar(9)) + CASE WHEN fs.counter < 10 THEN '00' WHEN fs.counter < 100 THEN '0' ELSE '' END + Cast(fs.counter as varchar(3))) as varchar(12)) as" 
SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as"
      'SQL = SQL & " codfrente, s.descricao, left(fs.codservico,6) as codservico, um.nome, fs.coeficiente, so.valor, Round(fs.coeficiente*so.valor,2) as total, Left(Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(fs.codfrente as varchar(8))) as varchar(8)),2) as 'Frente', Left(Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(fs.codfrente as varchar(8))) as varchar(8)),4) as 'Grupo'"
      SQL = SQL & " codfrente, s.descrSiiS, s.codservicoSiiS, um.nome, Replace(fs.coeficiente,'.',','), Replace(so.valor,'.',','), Replace(Round(fs.coeficiente*so.valor,2),'.',',') as total"
			SQL = SQL & " from frenteservico fs, servico s, unidademedida um, sysorcorcamento so, orcamento orc"
			SQL = SQL & " where (fs.codorcamento = orc.codorcamento)" 
			SQL = SQL & " and (fs.codservico = s.codservico)" 
			SQL = SQL & " and (left(fs.codservico,6) = so.codservico)" 
			SQL = SQL & " and (not s.codservico in (select se.codservicoespecial from servicoespecial se, orcamento orc, servico s where (se.codservicoespecial=s.codservico) and (se.codorcamento=orc.codorcamento) and (orc.codlicitacao=" & CodLicita & ")))"
			SQL = SQL & " and (fs.codfrente = so.codfrente)"
			SQL = SQL & " and (s.codunidademedida = um.codunidademedida)"
			SQL = SQL & " and (so.id_licitacao = orc.codlicitacao)"
			SQL = SQL & " and (so.id_licitacao = " & CodLicita & ")"
			SQL = SQL & " and (so.id_licitante = " & CodLicitante & ")"
		
			SQL = SQL & " UNION"
		
			'*** ITEM COM 12 CASAS ****SQL = SQL & " select Cast((CASE WHEN LEN(fs.codfrente) < 11 THEN '00' WHEN LEN(fs.codfrente) < 12 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 11 THEN '7' WHEN LEN(fs.codfrente) < 12 THEN '8' ELSE '9' END)) as varchar(9)) + CASE WHEN fs.counter < 10 THEN '00' WHEN fs.counter < 100 THEN '0' ELSE '' END + Cast(fs.counter as varchar(3))) as varchar(12)) as" 
			SQL = SQL & " select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as"
			SQL = SQL & " codfrente, s.nome, (left(fs.codservico,6)) as codservico, um.nome as nomeum," 
			SQL = SQL & " Replace(fs.coeficiente,'.',',') as quant, Replace(so.valor,'.',','), Replace((Round(fs.coeficiente*so.valor,2)),'.',',') as total"
			SQL = SQL & " from frenteservico fs, servicoespecial s, unidademedida um, sysorcorcamento so, orcamento orc"
			SQL = SQL & " where (fs.codorcamento = s.codorcamento)"
			SQL = SQL & " and (s.codorcamento = orc.codorcamento)"
			SQL = SQL & " and (fs.codservico = s.codservicoespecial)"
			SQL = SQL & " and (left(fs.codservico,6) = so.codservico)"
			SQL = SQL & " and (fs.codfrente = so.codfrente)"
			SQL = SQL & " and (s.codunidademedida = um.codunidademedida)"
			SQL = SQL & " and (so.id_licitacao = orc.codlicitacao)"       
			SQL = SQL & " and (so.id_licitacao = " & CodLicita & ")"
			SQL = SQL & " and (so.id_licitante = " & CodLicitante & ")"
		
			SQL = SQL & " UNION"
		
			'*** ITEM COM 12 CASAS ****SQL = SQL & " select Cast((CASE WHEN LEN(codfrente) < 11 THEN '00' WHEN LEN(codfrente) < 12 THEN '0' ELSE '' END + Cast(codfrente as varchar(12))) as varchar(12)) as codfrente,nomefrente as nome,null,null,null,null,null"
			SQL = SQL & " select Cast((CASE WHEN LEN(codfrente) < 8 THEN '0' ELSE '' END + Cast(codfrente as varchar(8))) as varchar(8)) as codfrente,nomefrente as nome,null,null,null,null,null"
			SQL = SQL & " from orcamentofrente orcf, orcamento orc"
			SQL = SQL & " where (orcf.codorcamento = orc.codorcamento) and (orc.codlicitacao = " & CodLicita & ")"
			'SQL = SQL & " order by codfrente"
'' response.write(SQL)
''conn.Execute("INSERT INTO OPENROWSET ('Microsoft.ACE.OLEDB.12.0', 'EXCEL 12.0;Database=E:\Sistemas\SPO\download\Xls\LicXls_" & session("codusuario") & ".xlsm','SELECT ITEM,ESPEC,NPRECO,UNID,QUANT,PUNIT,TOTAL FROM [Planilha$]')" & SQL) 
       
set fs=nothing

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
''Response.Redirect("download/Xls/LicXls_"& session("codusuario") & ".xlsm?x=" & Now)


If Err.Number <> 0 Then
   Response.write(Err.Number)
   response.write("<br>")
   response.write(Err.description)
   response.write("<br>")
   response.write(query)
   response.write("<br><br>")
   response.end
end if
                          
on error goto 0

%>

</body>
<html>