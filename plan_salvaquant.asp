<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/log_plan.inc"-->
<html>
<head>
<body>

<% CodOrcamento	= Request("co") %>
<% CodFrente	= Request("cf") %>
<% CodServico	= Request("cs") %>
<% Coeficiente	= Replace(Request("coef"),".","") %>
<% Coeficiente	= Replace(Coeficiente,",",".") %>
<% CodUN		= Session("codUN") %>

<%
'if Len(CodFrente) = 10 then
'	CodFrente = Left(CodFrente,7)&"000"
'elseif Len(CodFrente) = 11 then
'	CodFrente = Left(CodFrente,8)&"000"
'else
'	CodFrente = Left(CodFrente,9)&"000"
'end if

if Len(CodFrente) = 7 then
	CodFrente = Left(CodFrente,5)&"00"
else
	CodFrente = Left(CodFrente,6)&"00"
end if
%>

<% SQL = "EXECUTE altFrenteServicoHana "& Session("codUsuario") & "," & CodFrente & "," & CodOrcamento & "," & CodServico & "," & CodUN & "," & Coeficiente%> 
<% CONN.Execute(SQL) %>

<%

if Session("codgrupousuario") = 10 then
  'FoiVoce("A")
end if

%>

<% CONN.Close %>

<script>
	window.close();
</script>

</body>
</head>
</html>