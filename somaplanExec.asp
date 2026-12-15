<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/log_plan.inc" -->
<%Server.ScriptTimeout=30500%>
<%CONN.CommandTimeout=30500%>
<% Plan1 = Request("Plan1") 
   Plan2 = Request("Plan2") %>
   
   
<!--Julio - 03/10/06----------------------------------
	BLOQUEIO ACESSO NÃO AUTORIZADO-->
<%
if Plan1 = "" then
	CodOrcamentoTemp = 0
else
	CodOrcamentoTemp = Plan1
end if

%>

<!--#include file="include/bloqueio.asp"-->

<!---------------------------------------------------->

   
<%set RS = server.createobject("adodb.recordset")
   
'Copia os serviços especiais----------------------------------
'SQL = "INSERT INTO servicoespecial (codservicoespecial,codorcamento,codunidademedida,nome,precounitario,observacao)  select codservicoespecial,"& Plan1 &",codunidademedida,nome,precounitario,observacao from servicoespecial where (codorcamento = "& Plan2 &") and (codservicoespecial not IN (select codservicoespecial from servicoespecial where codorcamento = "& Plan1 &"))"

SQL = "INSERT INTO PrecoServicoEspecial (codservico,codorcamento,precounitario)  select codservico,"& Plan1 &",precounitario from PrecoServicoEspecial where (codorcamento = "& Plan2 &") and (codservico not IN (select codservico from PrecoServicoEspecial where codorcamento = "& Plan1 &"))"

CONN.Execute(SQL)
'------------------------------------------------------------


'Pega a maior frente da primeira planilha--------------------
SQL = "select Max(Cast(Left(codfrente,Len(codfrente)-6) as Int)) as MaxFrente from orcamentofrente where codorcamento = " & Plan1
Set RS = CONN.Execute(SQL)

MaxFrente = RS("MaxFrente")

RS.Close
'------------------------------------------------------------


'Copia OrcamentoFrente---------------------------------------
'SQL = "INSERT INTO orcamentofrente (codfrente,codorcamento,nomefrente,codservico) select (codfrente+"& MaxFrente &"000000) as codfrentenovo,"& Plan1 &",nomefrente,codservico from orcamentofrente where codorcamento = " & Plan2

SQL = "INSERT INTO orcamentofrente (codfrente,codorcamento,nomefrente,codservico,CodGrupo) select (codfrente+"& MaxFrente &"000000) as codfrentenovo,"& Plan1 &",nomefrente,codservico,CodGrupo from orcamentofrente where codorcamento = " & Plan2

CONN.Execute(SQL)
'------------------------------------------------------------


'Copia FrenteServico-----------------------------------------
'SQL = "INSERT INTO frenteservico (codfrente,codorcamento,codservico,codun,item,coeficiente,counter,indice) select (codfrente+"& MaxFrente &"000000) as codfrentenovo,"& Plan1 &",codservico,codun,item,coeficiente,counter,indice from frenteservico where codorcamento = " & Plan2

SQL = "INSERT INTO frenteservico (codfrente,codorcamento,codservico,codun,item,coeficiente,counter,indice,CodServicoNovo) select (codfrente+"& MaxFrente &"000000) as codfrentenovo,"& Plan1 &",codservico,codun,item,coeficiente,counter,indice,CodServicoNovo from frenteservico where codorcamento = " & Plan2

CONN.Execute(SQL)
'------------------------------------------------------------



CodOrcamento=Plan1
CodOrcamentoSomado=Plan2
'FoiVoce("ASoma")


CONN.Close


Response.Redirect "plan_planilha3.asp?codorcamento="& Plan1 & "&filtro=000000"%>

