<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<!---- BLOQUEIO ACESSO NÃO AUTORIZADO----------------->
<%
	CodOrcamentoTemp = Request.form("CodOrcamento")
%>

<!--#include file="include/bloqueio.asp"-->

<!---------------------------------------------------->

<% 
if Request.form("edicao") = "true" then
    edicao = 1
else
    edicao = 0
end if

if Request.form("tipo") = "INC" then
    CONN.Execute( "INSERT INTO Orcamento_Usuarios (codorcamento,codusuario,edicao) VALUES  (" & Request.form("CodOrcamento") & "," & Request.form("codusuario") & "," & edicao & ")" )
elseif Request.form("tipo") = "EXC" then
    CONN.Execute( "DELETE Orcamento_Usuarios WHERE codorcamento=" & Request.form("CodOrcamento") & " AND codusuario=" & Request.form("codusuario") )
else
    CONN.Execute( "UPDATE Orcamento_Usuarios SET edicao="& edicao &"  WHERE codorcamento=" & Request.form("CodOrcamento") & " AND codusuario=" & Request.form("codusuario") ) 
end if

%>