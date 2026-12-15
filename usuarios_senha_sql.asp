<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 18/09/2017
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Revalidação de acesso dos usuários
  '------------------------------------------------------------------------------------------------
  
CodUsuario = Request("CodUsuario")
%>

<html>
<title></title>
<body>


<%    
      SQL = "UPDATE usuario SET validade=GETDATE()+180 where codusuario=" & CodUsuario
      rs = conn.Execute(SQL)
%>

<script>
window.opener.location.reload(false);
window.close();
</script>

</body>
<html>
