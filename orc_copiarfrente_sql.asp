<%@ Language=VBScript %>
<!--#include file="include/DBConnect.inc"-->

<!--Julio - 03/10/06----------------------------------
	 BLOQUEIO ACESSO NÃO AUTORIZADO-->
  <%
  CodOrcamento = request("codorcamento")
  if CodOrcamento = "" then
	 CodOrcamentoTemp = 0
  else
	 CodOrcamentoTemp = CodOrcamento
  end if

  %>

  <!--#include file="include/bloqueio.asp"-->

  <!---------------------------------------------------->


<%

set RsBloqueio=nothing

'Julio - 08/03/2018
'Verifica se a operação pode ser executada---------------------------------------------------------------------------------     

set verifica=conn.Execute("select CodOrcamento from Orcamento where CodOrcamento=" & request("codorcamento") & " and CodLicitacao is null")
if verifica.EOF then
      Response.write "Esta operação não é permitida!!<br>"
      response.end
end if

'set verifica=conn.Execute("select CodOrcamento from Orcamento where CodOrcamento=" & request("codorcamento") & " and (CodUN="& session("CodUn") &" or CodAdmin="& session("CodUn") &")")
'if verifica.EOF then
''      Response.write "Esta operação não é permitida!!<br>"
''      response.end
'end if

if session("codgrupousuario") < 2 then
        Response.write "Acesso Negado.<br>"
        response.end
end if

'-----------------------------------------------------------------------------------------------------------------------------'  
%>


<%
set codmax=conn.Execute("select max(codfrente) codmax from orcamentofrente where codorcamento="&request("codorcamento"))
%>
  
<%
'if len(codmax("codmax"))=10 then
''    codmax=left(codmax("codmax"),1)+1
'elseif len(codmax("codmax"))=11 then
''    codmax=left(codmax("codmax"),2)+1
'else                                                                                                                                                                                                      
''    codmax=left(codmax("codmax"),3)+1
'end if

if len(codmax("codmax"))=7 then
codmax=left(codmax("codmax"),1)+1
else
codmax=left(codmax("codmax"),2)+1
end if
%>
    
<%conn.Execute("dobrafrenteHana "&request("codorcamento")&","&request("codfrente")&","&codmax)%>

<!--Carrega o combo do filtro da planilha------------------------------------>
    <%if Instr(1, Session("FiltroPlan"), "combofiltro=true") <> 0 then%>
			<% Session("Filtro") = "" %>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
			<% 'SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 11 THEN '00' WHEN LEN(fs.codfrente) < 12 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 11 THEN '7' WHEN LEN(fs.codfrente) < 12 THEN '8'  ELSE '9' END)) as varchar(9)) + CASE WHEN fs.counter < 10 THEN '00' WHEN fs.counter < 100 THEN '0'  ELSE '' END + Cast(fs.counter as varchar(3))) as varchar(12)) as codfrente from frenteservico fs where (right(codfrente,3) <> '000') and (fs.codorcamento = " & request("codorcamento") & ") UNION select Cast((CASE WHEN LEN(codfrente) < 11 THEN '00' WHEN LEN(codfrente) < 12 THEN '0' ELSE '' END + Cast(codfrente as varchar(12))) as varchar(12)) as codfrente from orcamentofrente where codorcamento = " & request("codorcamento") & " order by codfrente" %>
			<% SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente from frenteservico fs where (right(codfrente,2) <> '00') and (fs.codorcamento = " & request("codorcamento") & ") UNION select Cast((CASE WHEN LEN(codfrente) < 8 THEN '0' ELSE '' END + Cast(codfrente as varchar(8))) as varchar(8)) as codfrente from orcamentofrente where codorcamento = " & request("codorcamento") & " order by codfrente" %>
			<% Set RSFiltro = CONN.Execute(SQL) %>
			<%do while not RSFiltro.eof%>
          <% Session("Filtro") = Session("Filtro") & RSFiltro("codfrente") & "#" %>					
			<%RSFiltro.movenext%>
			<%loop%>
			<%RSFiltro.close%>
		<%end if%>
<!--------------------------------------------------------------------------->

<%
if request("Onde") = "PlanNova" then
	Response.Redirect("plan_planilha3.asp?codorcamento="&request("codorcamento")&Session("FiltroPlan"))
else
	Response.Redirect("orc_orcamento_alt.asp?codorcamento="&request("codorcamento"))
end if

%>
