<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 10/10/2018
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Revalidação de acesso dos usuários pelo gerente
  '------------------------------------------------------------------------------------------------
  
CodUsuario = Request("CodUsuario")


gerente = Request.ServerVariables("LOGON_USER")
'gerente = "spo_ad\mbmenezes"
gerente = Right(gerente,len(gerente)-inStr(gerente,"\"))

sql = "select LoginGerente from UnidadeNegocio where LoginGerente='"& gerente &"'"
set rsGerente=conn.execute(sql)

if rsGerente.eof then
   %> Você não está cadastrado como gerente! <%
   rsGerente.Close()

else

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

<% end if %>
