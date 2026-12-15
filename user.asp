<%
	'Response.Expires= 0
	'Session("codUsuario") = ""
	'Session("codUN") = ""
	'Session("UnidadeNegocio") = ""
	'Session("Error")=""
%>

<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<title>SPO - Sistema de Preços e Orçamentos</title>
<meta http-equiv="pragma" content="no-cache">

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

<SCRIPT LANGUAGE="JavaScript"> 

jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
}); 

function confere_pwd()
  {
  if(document.novasenha.pwd.value == "")
      {alert("Nova senha em branco!"); return false;}
	if (document.novasenha.pwd.value != document.novasenha.pwdconfirma.value)
	    {alert("A senha não confere!"); return false;}
  return true; 
  }
  
function confere_und()
  {
  if(document.cadusuario.codun.value == "0")
      {alert("Selecione uma unidade!"); return false;}
	else
	    {return true;}
   
  }

</script>

</head>

<body>

    <%Session("menu") = "User"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 50%; align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Usuário
        </div>
        
        <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
            <% 
            
            If Trim(Session("codUsuario")) <> "" Then 
                SQL = "select u.nome, un.Nome as Unid, un.NomeGerente, u.codGrupoUsuario, CONVERT(varchar, u.validade, 103) as validade, email from Usuario u INNER JOIN UnidadeNegocio un ON u.CodUN=un.CodUN where u.codUsuario=" & Session("codUsuario")
              	Set RSUser = CONN.Execute(SQL) 
              	
              	if request("tipo") = "senha" then
                  	if request("pwd")<>"" then
                        conn.execute("update usuario set senha='"&request("pwdconfirma")&"' where codusuario='"&session("codusuario")&"'")
                    end if
                end if
                
                if request("tipo") = "unidade" then
                        conn.execute("update usuario set codun="&request("codun")&", codgrupousuario=0 where codusuario="&session("codusuario"))
                        response.redirect("default.asp")
                end if
            %>
            
                <table width="85%" align="center">
                    <tr>
                        <td>
                            <h6><b>Nome:</b>&nbsp;<%=RSUser("Nome")%><br> </h6>
                            <h6><b>Unidade:</b>&nbsp;<%=RSUser("Unid")%><br> </h6>
                            <h6><b>E-mail:</b>&nbsp;<%=RSUser("email")%><br> </h6>
                            <h6><b>Gerente:</b>&nbsp;<%=RSUser("NomeGerente")%><br> </h6>
                            <h6><b>Nível Acesso:</b>&nbsp;
                                <%
                                    Select Case RSUser("codGrupoUsuario")
                                        Case 0 Response.Write("Sem Acesso")
                                        Case 2 Response.Write("Planilhas")
                                        Case 3 Response.Write("Planilhas e Licitações")
                                        Case 10 Response.Write("ADM")
                                        Case 11 Response.Write("Auditoria")
                                    End Select
                                %>
                            <br> </h6>
                            
                            <%if (CDATE(RSUser("validade")) - CDATE(now)) < 7 then%>
                                <div class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="A validade do seu acesso está expirando. O gerente da unidade deve renovar seu acesso no link AUTORIZAÇÃO (GERENTE), na página inicial do sistema.">
                                    <h6 style="color:f00"><b>Validade do Acesso:</b>&nbsp;<%=RSUser("validade")%><br> </h6>
                                </div>
                            <%else%>   
                                <h6><b>Validade do Acesso:</b>&nbsp;<%=RSUser("validade")%><br> </h6>
                            <%end if%>
                        <td>
                    <tr>
                </table>
                      
                <!---------------------
                
                <hr>
                
                <form name="novasenha" method="post" onSubmit="return confere_pwd();">
                    <input type="hidden" name="tipo" value="senha">
                    <table width="85%" align="center">
                        <tr valign="middle" style="background-color:#396da0;color: #fff;">
                            <td colspan="3" align="center">
                                TROCA DE SENHA
                            </td>
                        </tr>
                        <tr>
                            <td width="60%"><b>NOVA SENHA (Max. 10 caracteres):</b></td>
                            <td width="40%" colspan="2"><input type="password" class="form-control" name="pwd" maxlength="10"></td>
                        </tr>
                        <tr>
                            <td width="60%"><b>CONFIRMAR SENHA:</b></td>
                            <td width="40%" colspan="2"><input type="password" class="form-control" name="pwdconfirma"></td>
                        </tr>
                        <tr>
                            <td width="60%"></td>
                            <td width="20%" align="left"><button type="submit" class="btn btn-success btn-sm">&nbsp;&nbsp;&nbsp;&nbsp;OK&nbsp;&nbsp;&nbsp;&nbsp;</button></td>
                            <td width="20%" align="right"><button type="reset" class="btn btn-secondary btn-sm">LIMPAR</button></td></td>
                        </tr>
                    </table>
                </form>
                
                ----------------------------------->
                
                <hr>
                
                <%
                    SQL = "SELECT * FROM UnidadeNegocio ORDER BY Nome"
	                  Set rs = CONN.Execute(SQL)
                %>
                
                    <form name="cadusuario" method="post" onSubmit="return confere_und();">
                          <input type="hidden" name="tipo" value="unidade">
                          <table border="0" width="85%" align="center">
                              <tr valign="middle" style="background-color:#396da0;color: #fff;">
                                  <td colspan="2" align="center">
                                      TROCA DE UNIDADE
                                  </td>
                              </tr>
                              <tr height="80px" valign="top">
                                  <td colspan="2">
                                      Ao trocar de unidade, você <b>PERDERÁ</b> o acesso aos módulos de planilhas e licitações.<br>
                                      O gerente da nova unidade poderá conceder acesso à estes módulos através do link <b>"Autorização (Gerente)"</b>, na tela inicial do SPO.
                                  </td>
                              </tr>
                              <tr>
                                  <td colspan="2">
                            				  <b>Unidades:</b>
                                  </td>
                              </tr>
                          		<tr>
                            			<td width="80%">
                            				<select name="codun">
                            					<option value="0">Selecione a Unidade</option>
                            					<%While not rs.eof%>
                            						<option value="<%=rs("CodUN")%>"><%=rs("Nome")%> - <%=rs("Descricao")%></option>
                            					<%
                            					rs.MoveNext
                            					Wend
                            					%>
                            				</select>
                          			</td>
                          			<td align="left" width="20%">
                          			     <button type="submit" class="btn btn-success btn-sm">Alterar</button>
                          			</td>
                          		</tr>
                      	</table>
                    </form>
                
            <%end if%>
        </div>
        
    </div>
    
</body>

</html>
