<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
codorcamento = Request("codorcamento")
opc = Request("opc")
%>

<html>
<title></title>
<body>


<% 
      if opc = "marcar" then   
          SQL = "INSERT INTO Orcamento_Favorito (codorcamento, codusuario) VALUES ("& codorcamento &", "& session("codusuario") &")"
          conn.Execute(SQL)
      else
          SQL = "DELETE Orcamento_Favorito WHERE codorcamento="& codorcamento &" and codusuario="& session("codusuario")
          conn.Execute(SQL)
      end if
%>

<script>
window.opener.location.reload(false);
window.close();
</script>

</body>
<html>
