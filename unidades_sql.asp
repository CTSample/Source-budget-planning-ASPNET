<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 12/01/2024
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Transferência para outra unidade
  '------------------------------------------------------------------------------------------------
  
unDestino = Request("unDestino")
unOrigem = Request("unOrigem")
cbPlan = Request("cbPlan")
cbLic = Request("cbLic")
cbUser = Request("cbUser")

Tipo = Request("Tipo")

Sigla = Request("Sigla")
Descr = Request("Descr")
Login = Request("Login")
NomeGeren = Request("NomeGeren")

if Tipo = "Cad" then
  SQL = "select nome from UnidadeNegocio where nome = '"& Sigla &"'"
  Set RS_Unid = CONN.Execute(SQL)
end if

%>

<html>
<title></title>
<body>


<%

resp = ""

if Tipo = "Cad" then

    if RS_Unid.eof then
        SQL = "INSERT INTO UnidadeNegocio (Nome,Codigo,Descricao,LoginGerente,NomeGerente) VALUES ('"&Sigla&"','"&Sigla&"','"&Descr&"','"&Login&"','"&NomeGeren&"')"
        conn.Execute(SQL)
    else
        resp = "A unidade " & Sigla & " já está cadastrada!"
    end if

else

      if cbPlan="on" then
      
          SQL = "UPDATE Orcamento set codun="& unDestino &" where codun="& unOrigem
          conn.Execute(SQL)
          SQL = "UPDATE Orcamento set codadmin="& unDestino &" where codadmin="& unOrigem
          conn.Execute(SQL)
          SQL = "UPDATE Orcamento set CodUNLicit="& unDestino &" where CodUNLicit="& unOrigem
          conn.Execute(SQL)
          SQL = "UPDATE FrenteServico set codun="& unDestino &" where codun="& unOrigem
          conn.Execute(SQL)
          
          'response.write(SQL1&"<br>"&SQL2&"<br>"&SQL3&"<br>"&SQL4&"<br>")
      
      end if
      
      if cbLic="on" then
      
          SQL = "UPDATE SysOrcLicitacao set CodUN="& unDestino &" where CodUN="& unOrigem
          conn.Execute(SQL)
          SQL = "UPDATE SysOrcLicitacao set CodUNAutoriz="& unDestino &" where CodUNAutoriz="& unOrigem
          conn.Execute(SQL)
          SQL = "UPDATE SysOrcLicitacao set CodUNCria="& unDestino &" where CodUNCria="& unOrigem
          conn.Execute(SQL)
          
          'response.write(SQL1&"<br>"&SQL2&"<br>"&SQL3&"<br>")
          
      end if   
      
      if cbUser="on" then
      
          SQL = "UPDATE Usuario set CodUN="& unDestino &" where CodUN="& unOrigem
          conn.Execute(SQL)
          
          'response.write(SQL1&"<br>")
            
      end if
      
end if

 'response.write(Tipo)
      
Response.redirect("unidades.asp?resposta="&resp)
%>


</body>
<html>
