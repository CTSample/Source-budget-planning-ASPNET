<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 05/06/23
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Solicitação de download dos bancos
  '------------------------------------------------------------------------------------------------
  
%>

<html>
<title></title>
<body>


<%  
      'Utiliza o aplicativo para enviar e-mail ao superintendente
      Set wshShell = CreateObject ("WSCript.shell")
      
      wshshell.run "e:\Sistemas\SPO\ProgRelat\SPO_EnvioEmail.exe " & session("codusuario") & " GERENTE"
      
      set wshshell = nothing
      


      SQL = "INSERT INTO DownloadBancos (codusuario,DtSolic) VALUES (" & Session("codUsuario") & ", GetDate())"
      conn.Execute(SQL)  
     
      response.redirect("bancos.asp")
      
%>

</body>
<html>

