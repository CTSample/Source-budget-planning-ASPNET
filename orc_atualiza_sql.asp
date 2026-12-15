<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/log_plan.inc" -->
<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: William Júnior Caetano
  '	Data......: 05/01/2000
  '	Atualizado: 29/08/2006
  '	Por.......: Julio
  '	Descrição.: Cria uma nova planilha de orcamento sobre uma planilha existente com nova DataI0
  '------------------------------------------------------------------------------------------------%>

<!--#include file="include/DBConnect.inc"-->

<%Server.ScriptTimeout=50000%>
<%conn.CommandTimeout =5000%>

<% '<!--#include file="include/TrataErroBegin.inc"--> %>

<% CodOrcamento	= Request("CodOrcamento") %>
<% DataI0		= Right(Request("DataI0"),4) & Left(Request("DataI0"),2) %>
<% Porcentagem	= Request("Porcentagem") %>
<% CodUN		= Session("CodUN") %>
<% CodUsuario	= Session("codUsuario") %>
<% NovaPlanilha = Request.Form("np") %>


<!--Julio - 03/10/06----------------------------------
 BLOQUEIO ACESSO NÃO AUTORIZADO-->
<%
if CodOrcamento = "" then
 CodOrcamentoTemp = 0
else
 CodOrcamentoTemp = CodOrcamento
end if

%>

<!--#include file="include/bloqueio.asp"-->


<!---------------------------------------------------->

<%if NovaPlanilha = "sim" then%>

	<% SQL = "EXECUTE pesAnoMes '" & DataI0 & "'" %>
	<% Set RSAnoMes = CONN.Execute(SQL) %>
	<% If Not RSAnoMes.EOF Then %>
		<% If RSAnoMes("Status") = "F" Then %>	
			<% SQL = "EXECUTE insOrcamentoAtualiza " & CodOrcamento & ",'" & DataI0 & "'," & Porcentagem & "," & CodUN & "," & CodUsuario %>
			<% CONN.Execute(SQL) %>
			
<%'-------------  FOI VOCE ---------------------------%>
			<%set RsFv=Conn.execute("select max(codorcamento) as codorcamentonew from orcamento where codcriador="&CodUsuario)
				codorcamentonew=RsFv("codorcamentonew")
			RsFv.Close()
				'FoiVoce("Ii0Nova")
			%>
<%'-----------------------  FOI VOCE ---------------------- %>	
			<% Resposta="Nova+planilha+de+orçamento+gerada+com+sucesso!!!"%>
		<% Else %>
			<% Resposta = "O+preço+da+DataI0+informada+ainda+não+foi+fechado" %>
		<% End If %>
	<% Else %>
		<% Resposta = "A+DataI0+informada+não+existe" %>
	<% End If %>
	<% RSAnoMes.Close %>
	
	<% '<!--#include file="include/TrataErroEnd.inc"--> %>
	
<%else
	
	SQL = "UPDATE Orcamento SET DataI0 = " & DataI0 & " WHERE CodOrcamento = " & CodOrcamento
	CONN.Execute(SQL)
	
	SQL = "UPDATE ServicoEspecial SET PrecoUnitario = PrecoUnitario*(1+" & Porcentagem & "/100) WHERE CodOrcamento = " & CodOrcamento
	CONN.Execute(SQL)
	
	'FoiVoce("Ai0")
	
	Resposta = "Planilha de orçamento atualizada com sucesso!!!"

end if%>

<%
'------------SQL_NE = "select codservico from frenteservico where codorcamento="& CodOrcamento &" and codservico not in (select codservico from (select ps.codservico from precoservico ps, orcamento o where ps.anomes=o.datai0 and o.codorcamento="& CodOrcamento &" union select codservicoespecial from servicoespecial where codorcamento="& CodOrcamento &") servicos)"
'------------Set RS_NE = CONN.Execute(SQL_NE)
'------------If Not RS_NE.EOF Then
'------------  Depura = True
'------------else
'------------  Depura = False
'------------end if
%>

<% CONN.Close %>


<% 
'------------if Depura then
'------------  Response.Redirect "orc_cons.asp?CodOrcamento=" & CodOrcamento & "&Erro=1"
'------------else
'------------  Response.Redirect "orc_atualiza_alt.asp?Resposta=" & Resposta & "&CodOrcamento=" & CodOrcamento & "&np=" & NovaPlanilha
Response.Redirect "orc_principal.asp"
  
'------------end if  
%>
