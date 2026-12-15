<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 15/08/2006
  '	Atualizado: 
  '	Por.......: Julio
  '	Descrição.: Inclusão de Usuário
  '------------------------------------------------------------------------------------------------
%>
<!--#include file="include/DBConnect.inc"-->

<% codun = Request.Form("codun") %>
<% 'Grupo de usuário = 1 - Somente acesso aos Bancos de Preços
        ' - Alterado para 0 em 15/08/2012, nivel 1 nao terá mais cadastro. (Andre Melim)
	codgrupousuario = 0 %>
<% matricula = Trim(Request.Form("matricula")) %>
<%
	if len(matricula) < 7 then
		matricula = String(7-len(matricula),"0") + matricula
	end if
%>
<% nome = Request.Form("nome") %>
<% senha = Request.Form("senha") %>
<% email = Request.Form("email") %>

<%
SQL = "SELECT matricula FROM usuario WHERE matricula = '" & matricula & "'"
Set rs = CONN.Execute(SQL)
%>

<html>
<head>
</head>
<body>
<%

  if rs.eof then
	'' SQL = "INSERT INTO Usuario (codusuario,CodUN,codGrupoUsuario,matricula,nome,senha,email) VALUES ((select MAX(codusuario)+1 from Usuario),"&codun&","&codgrupousuario&",'"&matricula&"','"&nome&"','"&senha&"','"&email&"')" 

  '21/03/2017 - Acrescentado o campo validade, 6 meses
	'SQL = "INSERT INTO Usuario (codusuario, CodUN,codGrupoUsuario,matricula,nome,senha,email,validade) VALUES ((select MAX(codUsuario)+1 from Usuario),"&codun&","&codgrupousuario&",'"&matricula&"','"&nome&"','"&senha&"','"&email&"', DATEADD(m,6,GETDATE()))" 
    SQL = "INSERT INTO Usuario (CodUN,codGrupoUsuario,matricula,nome,senha,email,validade) VALUES ("&codun&","&codgrupousuario&",'"&matricula&"','"&nome&"','"&senha&"','"&email&"', DATEADD(m,6,GETDATE()))"
	CONN.Execute(SQL) 
	CONN.Close 

%>

	<font face="Arial, Helvetica, sans-serif" color="#000099" font size="4">
	Cadastro realizado com sucesso !!
	</font>
<%else%>
	<font face="Arial, Helvetica, sans-serif" color="#FF0000" font size="4">
	Já existe um cadastro com esta matrícula !!
	</font>
	<br>
	Favor entrar em contato com o <a href="mailto:bancodeprecos@sabesp.com.br">TEV</a> para maiores esclarecimentos.
<%end if%>

</body>
</html>