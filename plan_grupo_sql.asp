<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/log_plan.inc" -->
<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: William Júnior Caetano
  '	Data......: 23/04/1999
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Inclusão, alteração e exclusão de sub-frentes de serviço
  '------------------------------------------------------------------------------------------------%>

<!--#include file="include/DBConnect.inc"-->

<% CodOrcamento = Request("CodOrcamento") %>
<% CodFrente = Request("CodFrente") %>
<% codservico = Request("codservico")%>
<% LimiteCodFrente = Request("LimiteCodFrente") %>
<% NomeSubFrente = UCase(Request("NomeSubFrente")) %>
<% CodSubFrente = Request("CodSubFrente") %>
<% CodLimiteSubFrente = CDbl(CodSubFrente) + 1000000 %>

<% Select Case UCase(Request("Tipo")) %>

	<% Case "A" %>
		<% SQL = "EXECUTE altOrcamentoFrente " & CodOrcamento &  "," & CodSubFrente & ",'" & Replace(NomeSubFrente,"'","''") & "'" %>
		<% CONN.Execute(SQL) %>
	<%'FoiVoce("A")%>
		<% Resposta = "A" %>

<% End Select %>

<% if Resposta = "X" then%>
	<table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
		<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
			<td bordercolor="#330099" align="center">
				<b><% ="O Grupo selecionado já está cadastrado!" %></b>
			</td>
		</tr>
	</table>
	<p>
		<a href="<%="plan_planilha2.asp?codorcamento=" & CodOrcamento & Session("FiltroPlan") & "&x=0#" & String(8-Len(CodFrente),"0")&CodFrente%>"><img src="img\btvoltar.gif" border="0"></a>
	</p>
	
	<% CONN.Close %>
	
<%else%>

  <!--Carrega o combo do filtro da planilha------------------------------------>
    <%if Instr(1, Session("FiltroPlan"), "combofiltro=true") <> 0 then%>
			<% Session("Filtro") = "" %>
			<% 'SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente from frenteservico fs where (right(codfrente,2) <> '00') and (fs.codorcamento = " & CodOrcamento & ") UNION select Cast((CASE WHEN LEN(codfrente) < 12 THEN '0' ELSE '' END + Cast(codfrente as varchar(12))) as varchar(12)) as codfrente from orcamentofrente where codorcamento = " & CodOrcamento & " order by codfrente" 
         SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 11 THEN '00' WHEN LEN(fs.codfrente) < 12 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 12 THEN '8' ELSE '9' END)) as varchar(9)) + CASE WHEN fs.counter < 100 THEN '00' ELSE CASE WHEN fs.counter < 10 THEN '0' ELSE '' END END + Cast(fs.counter as varchar(3))) as varchar(12)) as codfrente from frenteservico fs where (right(codfrente,3) <> '000') and (fs.codorcamento = " & CodOrcamento & ") UNION select Cast((CASE WHEN LEN(codfrente) < 11 THEN '00' WHEN LEN(codfrente) < 12 THEN '0' ELSE '' END + Cast(codfrente as varchar(12))) as varchar(12)) as codfrente from orcamentofrente where codorcamento = " & CodOrcamento & " order by codfrente"
      %>
			<% Set RSFiltro = CONN.Execute(SQL) %>
			<%do while not RSFiltro.eof%>
          <% Session("Filtro") = Session("Filtro") & RSFiltro("codfrente") & "#" %>					
			<%RSFiltro.movenext%>
			<%loop%>
			<%RSFiltro.close%>
		<%end if%>
  <!--------------------------------------------------------------------------->
  
  <% CONN.Close %>

	<% Response.Redirect "plan_planilha3.asp?CodOrcamento=" & CodOrcamento & Session("FiltroPlan") & "&x=0#" & String(8-Len(CodFrente),"0")&CodFrente%>
<%end if%>
