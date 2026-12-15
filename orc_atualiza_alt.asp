<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<html>
<head>
<title>Atualização</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>

<style>
#div1 {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 50%; 
        top: 60%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000; /* Faz com que fique sobre todos os elementos da página */
}
</style>


<script LANGUAGE="JavaScript">

//---------------------------------------------------------------------------------------------------
<!--#include file="include/EstaVazio.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/EMesAno.js"-->
//---------------------------------------------------------------------------------------------------


jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
});


function Atualizar(form)
{
	if ( EstaVazio(form.DataI0.value) )
	   	{
		alert("Preencha o campo \"DataI0\"");
		return false;
		}

	//if (! EMesAno(form.DataI0.value) )
	//	{alert("Informe o campo \"DataI0\" no formato \"mm/aaaa\"");return false;}
	
	Preco = EDecimal2(form.Porcentagem.value,",.",4);

	if (Preco == "v")
		{alert("Preencha o campo \"Coeficiente para serviços especiais\"");return false;}
	if (Preco == "e")
		{alert("Entrada inválida para o campo \"Coeficiente para serviços especiais\"");return false;}
	if (Preco == "s")
		{alert("Utilize apenas um separador para o campo \"Coeficiente para serviços especiais\"");return false;}

	form.Porcentagem.value = Preco;

	return true;
}

//---------------------------------------------------------------------------------------------------

function EDecimal2(numero,separadores,decimais)
{
//---------------------------------------------------------------------------------------------------
// Criado Por:  William Júnior Caetano
// Data......:  16/03/1999
// Atualizado:  16/03/1999
// Por.......:  William Júnior Caetano
// Descrição.:  ENTRADAS
//				numero = valor do campo do formulário
//				separadores = são os separadores a serem validados
//				decimais = quantidade maxima de casas decimais permitida
//				SAÍDAS
//				v - Se o campo estiver vazio
//				e - Se a entrada de dados for inválida
//				s - Se existir mais de um separador
//				ou o resultado do campo formatado com ponto (.) para separar as decimais			
//---------------------------------------------------------------------------------------------------

	var separador = new Array(99)
	
	if (numero == "")
		return "v";
	//esse retorno indica que o campo está vazio.
	
	for (var vaAux=0; vaAux<separadores.length; vaAux++)
	{
		separador[vaAux] = separadores.charAt(vaAux);
	}

	var existeseparador = 0;
	for (var vaAux=0; vaAux<numero.length; vaAux++)
	{
		var passou = true;
		for (var vaAux2=0; vaAux2<separadores.length; vaAux2++)
		{
			if ( numero.charAt(vaAux) == separador[vaAux2] )
				{existeseparador = existeseparador + 1; passou = false;}
		}
		if (existeseparador > 1)
			return "s";
		//esse retorno indica que existe mais de um separador no número
		//if (passou)
		//{
		//	if( ( (numero.charAt(vaAux) >= "0") && (numero.charAt(vaAux) <= "9") ) == false )  
		//		return "e";
			//esse retorno indica que a entrada de dados foi inválida.
		//}
	}

	var resultado = "";		
	for (var vaAux=0; vaAux<separadores.length; vaAux++)
	{
		if ( numero.charAt(0) == separador[vaAux] )
		{
			resultado = "0.";
			for (var vaAux=1; vaAux<=decimais; vaAux++)
				{resultado = resultado + numero.charAt(vaAux);}
			return resultado;
		}
	}

	for (var vaAux=0; vaAux<numero.length; vaAux++)
	{
		for (var vaAux2=0; vaAux2<separadores.length; vaAux2++)
		{
			if ( numero.charAt(vaAux) == separador[vaAux2] )
			{
				resultado = resultado + ".";
				for (var vaAux3=1; vaAux3<=decimais; vaAux3++)
					{resultado = resultado + numero.charAt(vaAux+vaAux3);}
				return resultado;
			}
		}
		resultado = resultado + numero.charAt(vaAux);
	}
	
	resultado = resultado + ".";
	for (var vaAux=1; vaAux<=decimais; vaAux++)
		{resultado = resultado + "0";}
	return resultado;
}

//---------------------------------------------------------------------------------------------------

function Formatai0(e,campo){
	var codigo;
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}

	if ((codigo < 48) || (codigo > 57)) return false;

	if (campo.value.length == 2)
		campo.value += "/";
}

//---------------------------------------------------------------------------------------------------

function PosicionarDiv(visivel){  
  var conteudo = document.getElementById("div1");
  if (visivel){
    conteudo.style.display = "block";
  }
  else{
    conteudo.style.display = "none";
  }
}
</script>

</head>

<body>

<%CodOrcamento = Request.Form("CodOrcamento")%>

<!--Julio - 03/10/06----------------------------------
 BLOQUEIO ACESSO NÃO AUTORIZADO-->
<%
if CodOrcamento = "" then
 CodOrcamentoTemp = 0
else
 CodOrcamentoTemp = CodOrcamento
end if

%>

<!--#include file="include/bloqueio.asp"-->

<!---------------------------------------------------->


    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 50%;align:center;height: 60%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Planilha para Orçamento - Atualização (i0)
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">


                  <% Resposta = Request("Resposta") %>
                  
                  <table width="100%" border="0" align="center">
                      <tr> 
                        	<td width="100%"> 
      
                            		<form name="atualiza" action="orc_atualiza_sql.asp" method="post" onSubmit="return Atualizar(this);">
                              				<table border="0" width="100%" cellpadding="0" cellspacing="0" border="0">
                              				    <tr height="40px">
                                    					<td align="left" width="30%">
                                                  <b>ID:</b>
                                    					</td>
                                    					<td width="70%" align="left">
                                      						<% =CodOrcamento %>
                                    					</td>
                                  				</tr>
                                  				<tr height="40px">
                                    					<td align="left" width="30%">
                                                  <b>Objeto:</b>
                                    					</td>
                                    					<td width="70%" align="left">
                                      						<% SQL = "EXECUTE pesOrcamento " & CodOrcamento %>
                                      						<% Set RS = CONN.Execute(SQL) %>
                                      						<input type="Hidden" name="CodOrcamento" value="<% =RS("CodOrcamento") %>">
                                      						<% =RS("Descricao") %>
                                    					</td>
                                  				</tr>
                                  				<tr height="40px">
                                    					<td align="left">
                                    					   <b>Data I0 Atual:</b>
                                    					</td>
                                    					<td align="left">
                                    					   <%=Right(rs("datai0"),2)&"/"&Left(rs("datai0"),4)%>
                                    					   <% RS.Close %>
                                    					</td>
                                  				</tr>
                                  				<tr height="40px">
                                    					<td align="left">
                                    					   <b>Atualizar Data I0 para:</b>
                                    					</td>
                                    					<td align="left">
                                      						<%sql_anomes = "SELECT DISTINCT anomes, Left(anomes,4) as Ano, Right(anomes,2) as Mes  FROM fechamentomes where status='F' ORDER BY anomes DESC"
                                      	 					set RS_anomes = Conn.Execute(sql_anomes)%>
                                      						
                                      						<select name="DataI0Lista" onChange="javascript:document.atualiza.DataI0.value = document.atualiza.DataI0Lista.value;">
                                      						<%Do While Not RS_anomes.EOF%>
                                      						<option value="<%=RS_anomes("Mes")&"/"&RS_anomes("Ano")%>" <%if Request("mesAno") = RS_anomes("anomes") then response.Write(" selected") end if%>><%=RS_anomes("Mes")&"/"&RS_anomes("Ano")%></option>
                                      						<%RS_anomes.MoveNext
                                      						Loop%>
                                      						</select>
                                      						ou

                                      						<input type="text" name="DataI0" maxlength="7" size="7" onKeyPress="return Formatai0(event,this)">
                                      						<img src="img/Interrog.png" width="20px"  class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Se for utilizar preços do banco TEV, selecione o i0 na lista, caso contrário digite o i0 no campo ao lado.">

                                      						<script>
                                      							 document.atualiza.DataI0.value = document.atualiza.DataI0Lista.value;
                                      						</script>
                                    					</td>
                                  				</tr>
                                  				<tr height="40px">
                                    					<td align="left">
                                    					   <b>Serviços especiais (%)</b>
                                    					</td>
                                    					<td align="left">
                                    					   <input type="Text" name="Porcentagem" size="7" align="right" maxlength="7" value="0">%   
                                    					</td>
                                  				</tr>
                              				</table>



                                            		<br>
                                            		
                                            
                                            
                                  		<% If Resposta <> "" Then %>
                                      			<table width="100%" border="1" cellspacing="2" cellpadding="2" bordercolor="#000099" bordercolordark="#000099" bordercolorlight="#000099">
                                          			<tr>
                                            				<td align="left" bgcolor="#FDE7C6"> 
                                            					<font color="#000099" face="Arial, Helvetica, sans-serif" size="2"><b>
                                            						<% =Resposta %>
                                            					</b></font>
                                            				</td>
                                          			</tr>
                                      			</table>
                                  			<br>
                                  		<% End If %>
                                            		
                                            		
                                  		<!---------------------------------------------------------------------------->
                                  		
                                  		<%if Resposta <> "Planilha de orçamento atualizada com sucesso!!!" then%>
                                  		    <p align="center">
                                  		    <button type="submit" class="btn btn-success btn-sm" onclick="javascript:PosicionarDiv(true)">Atualizar</button>
                                  		    </p>
                                  		<%end if%>
                                  		
                            		</form>
                        
                        	</td>
                      </tr>
                  </table>


        </div>
        
    </div>

</body>
</html>
<% Conn.close %>

<div id="div1" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
    <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
      <tr>
        <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
        <td>&nbsp;<i>Aguarde...</i></td>
      </tr>
    </table>                            
</div>

<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>
