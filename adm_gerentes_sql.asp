<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 30/07/2023
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Alteração de gerente da unidade
  '------------------------------------------------------------------------------------------------
  
'CodUsuario = Request("CodUsuario")
'NivelAcesso = request("NivelAcesso")

Nome = UCASE(request("nome2"))
Login = LCASE(request("login2"))
Unid = request("unid2")
UnAnts = request("UnAnts")

%>

<html>
<title></title>
<body>


<%    'select * from usuario where nome like 'p%'"

      if UnAnts <> "VAZIO" then
          SQL = "UPDATE UnidadeNegocio SET LoginGerente=null, NomeGerente=null where nome IN ("& UnAnts &")"
          conn.Execute(SQL)
          'response.write(SQL&"<br>")
      end if
      
      SQL = "UPDATE UnidadeNegocio SET LoginGerente='"& Login &"', NomeGerente='"& Nome &"' where nome IN ("& Unid &")"
      conn.Execute(SQL)
      'response.write(SQL)
      
      response.redirect("adm_gerentes.asp")
%>


</body>
<html>
