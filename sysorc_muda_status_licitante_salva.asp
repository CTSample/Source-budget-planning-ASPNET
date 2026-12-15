<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<html>
<head>
<title>Planilha de orçamentos</title>

</head>

<body text="#000000" link="#000099" vlink="#990000" alink="#FF0000">
<%
for i=1 to request("CodLicitante").count
 'response.write(request("CodLicitante")(i) &" - "& request("status")(i) & "<br>")
 Sql = "update SysOrcLicitante set status="& request("status")(i) &" where id="& request("CodLicitante")(i)
 Conn.Execute(sql)
next

response.redirect("sysorc_principal.asp")

%>
<font color="#000099"><b><font face="Arial, Helvetica, sans-serif" size="2">Alterações de Status Efetuadas !</font></b></font><br>
<a href="sysorc_principal.asp" ONMOUSEOVER="self.status='Voltar';return true;" ONMOUSEOUT="self.status='';return true;">voltar</a>
<p>&nbsp;</p>
<%
Conn.close
set Conn = nothing
%>
</body>
</html>