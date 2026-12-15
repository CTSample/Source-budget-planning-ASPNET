<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 15/08/2006
  '	Atualizado: 
  '	Por.......: Julio
  '	Descrição.: Cadastro de Usuários
  '------------------------------------------------------------------------------------------------%>

<!--#include file="include/DBConnect.inc"-->
<script language="javascript" src="include/Trim.js"></script>
<%
	SQL = "SELECT * FROM UnidadeNegocio where ativa=1 ORDER BY Nome"
	Set rs = CONN.Execute(SQL)
%>

<html>
<head>
<title></title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>

<script language="JavaScript">
function verifica()
{
	if (document.cadusuario.codun.value == "0")
		{alert("Selecione uma Unidade!"); 
		return false;}
	if (Trim(document.cadusuario.matricula.value) == "")
		{alert("Digite a sua matrícula!");
		document.cadusuario.matricula.focus();
		return false;}
	if (Trim(document.cadusuario.nome.value) == "")
		{alert("Digite o seu nome!");
		document.cadusuario.nome.focus();
		return false;}
	if (Trim(document.cadusuario.senha.value) == "")
		{alert("Digite a sua senha!");
		document.cadusuario.senha.focus();
		return false;}
	if (Trim(document.cadusuario.csenha.value) == "")
		{alert("Digite a confirmação da senha!");
		document.cadusuario.csenha.focus();
		return false;}
	if (Trim(document.cadusuario.email.value) == "")
		{alert("Digite o seu e-mail!");
		document.cadusuario.email.focus();
		return false;}
	if (document.cadusuario.senha.value != document.cadusuario.csenha.value)
		{alert("Senha inválida! Os campos senha e confirmação devem ser iguais.");
		document.cadusuario.senha.focus();
		return false;}
		
	return true;
}

function SoNum(e){
	var codigo;
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}

	if ((codigo < 48) || (codigo > 57)) return false;
}
</script>
</head>
<meta http-equiv="pragma" content="no-cache">
<body onLoad="document.cadusuario.matricula.focus();">

    <%Session("menu") = "Inicio"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 55%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Cadastro de novo usuário
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
            <div class="alert alert-warning text-dark" role="alert">
                <b>IMPORTANTE :</b><br>
                A liberação do acesso aos módulos Planilha de Preços e Contratações, deve ser feito pelo gerente da unidade, através do link <b>Autorização(Gerente)</b>, na página inicial do sistema.
            </div>
        
                
                <form name="cadusuario" method="post" action="cadastro_usuario_sql.asp" onSubmit="return verifica();">
                    <table width="100%" border="1" height="230px" bgcolor="#FFFFFF">
                      <tr> 
                        <td align="center" valign="top"> 
                                <table width="95%" border="0">
                                      <tr><td colspan=2>&nbsp;</td></tr>
                                      
                                  		<tr height="40px">
                                  			<td width="20%">
                                    				<b>Unidade:</b>
                                  			</td>
                                  			<td>
                                    				<select name="codun">
                                    					<option value="0">Unidade</option>
                                    					<%While not rs.eof%>
                                    						<option value="<%=rs("CodUN")%>"><%=rs("Nome")%> - <%=rs("Descricao")%></option>
                                    					<%
                                    					rs.MoveNext
                                    					Wend
                                    					%>
                                    				</select>
                                			  </td>
                                  		</tr>
                                  		
                                  		<tr height="40px">
                                    			<td width="20%">
                                      				<b>Matrícula:</b>
                                    			</td>
                                    			<td width="80%">
                                    				  <input type="text" name="matricula" size="15" maxlength="7" onKeyPress="return SoNum(event)"> <font size="2">(Matr. com dígito e sem separadores. Ex.: 1234567 para matr. 123.456-7)</font>
                                    			</td>
                            		      </tr>
                            		      
                                  		<tr height="40px">
                                  			<td>
                                  				<b>Nome:</b>
                                  			</td>
                                  			<td>
                                  				<input type="text" name="nome" size="70" maxlength="100">
                                  			</td>
                                  		</tr>
                                  		
                                  		<!---------------------------
                                  		<tr height="40px">
                                  			<td>
                                  				<b>Senha:</b>
                                  			</td>
                                  			<td>
                                  				<input type="password" name="senha" size="15" maxlength="10">
                                  			</td>
                                  		</tr>
                                  		
                                  		<tr height="40px">
                                  			<td>
                                  				<b>Confirmar senha:</b>
                                  			</td>
                                  			<td>
                                  				<input type="password" name="csenha" size="15" maxlength="10">
                                  			</td>
                                  		</tr>
                                  		---------------------------->
                                  		
                                  		<tr height="40px">
                                  			<td>
                                  				<b>Login:</b>
                                  			</td>
                                  			<td>
                                  				<!----<input type="text" name="email" size="15" maxlength="50">@sabesp.com.br---->
                                                <input type="text" name="email" size="30" maxlength="50">
                                  			</td>
                                  		</tr>
                                  		
                                  		<tr height="40px">
                                  			<td colspan="2" align="right">
                                  			 <button type="submit" class="btn btn-success">Cadastrar</button>
                                  			</td>
                                  		</tr>
                                  		
                                  		<tr><td colspan=2>&nbsp;</td></tr>
                                  		
                            	</table>
                        </td>
                      </tr>
                    
                    </table>
                
                </form>
        
        </div>
        
    </div>


 
</body>
</html>
