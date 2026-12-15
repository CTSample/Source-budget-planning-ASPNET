<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<!--#include file="include/log_plan_licit.inc" -->

<html>
<head>
<title></title>

</head>
<%Cod_Licitante=Request("CodLicitante")%>
<%'foivoce_L("EL")%>

<body bgcolor="#FFFFFF" background="img/fun_men.jpg" text="#000000" link="#000099" vlink="#990000" alink="#FF0000">
<%
Sql = "delete from SysOrcOrcamento where id_Licitante="& Cod_Licitante
Conn.Execute(sql)

Sql = "delete from SysOrcLicitante where id="& Cod_Licitante
Conn.Execute(sql)

'response.write(sql)
'response.write("<script>alert('Licitante selecionada excluída !');</script>")
%>

<!-----------------------
<font color="#000099"><b><font face="Arial, Helvetica, sans-serif" size="2">Licitante selecionada excluída !</font></b></font><br>
<a href="sysorc_principal.asp" ONMOUSEOVER="self.status='Voltar';return true;" ONMOUSEOUT="self.status='';return true;">voltar</a>
<p>&nbsp;</p>
------------------------>

<%
Conn.close
set Conn = nothing
%>

<%'response.redirect("sysorc_principal.asp")%>

</body>
</html>