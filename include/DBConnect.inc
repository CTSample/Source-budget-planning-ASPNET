<%
conexao = "Driver={SQL Server};Server=;Database=;Uid=;Pwd=;"

Set Conn = Server.CreateObject("ADODB.Connection")
Conn.Open conexao
%>