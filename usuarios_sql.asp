<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 06/06/2017
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Alteração de dados dos usuários
  '------------------------------------------------------------------------------------------------
  
CodUsuario = Request("CodUsuario")
TipoAltera = Request("TipoAltera")
NivelAcesso = Request("NivelAcesso")
CodUN = Request("CodUN")

%>

<html>
<title></title>
<body>


<%    'select * from usuario where nome like 'p%'"
      
      if TipoAltera = "Nivel" then
            SQL = "UPDATE usuario SET codgrupousuario="& NivelAcesso &" where codusuario=" & CodUsuario
      elseif TipoAltera = "Codun" then
            SQL = "UPDATE usuario SET codun="& CodUN &" where codusuario=" & CodUsuario
      elseif TipoAltera = "Desativ" then
            SQL = "UPDATE usuario SET Desativado=1 where codusuario=" & CodUsuario  
            'response.write(SQL)
      end if
      
      conn.Execute(SQL)
%>

<script>
window.opener.location.reload(false);
window.close();
</script>

</body>
<html>
