<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/ConverteValor.inc" -->
<!--#include file="include/MesExtenso.inc" -->

<html>
<head>

<script language="JavaScript">
<!--#include file="include/InverteMesAno.js"-->
<!--#include file="include/substituir.js"-->
<!--#include file="include/splitstr.js"-->
<!--#include file="include/ENumero.js"-->
<!--#include file="include/EstaVazio.js"-->
<!--#include file="include/EMesAno.js"-->
<!--#include file="include/EInteiro.js"-->

function validarpesqPreco()
{
	if(EstaVazio(document.pes_preco.codServico.value))
	{
		alert("O campo \"Código\" deve ser preenchido!!");	
		return false;
	}
	
	if(document.pes_preco.mesAno.value > document.pes_preco.mesAnoFinal.value)
	{
		alert("O \"Mês/ano\" inicial deve ser menor que o final!!"); 
		return false;
	}

	return true;
}
</script>
<title></title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

</head>
<body>

    <%Session("menu") = "Serv"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 80%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Pesquisa de Serviços
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
            <% 
            'Este é o formulário de pesquisa de preço de serviço. Ele chama está propria página
            'onde o resultado da pesquisa será mostrado na parte inferior da página.
            'Esta formulário manda além do codServico e codUN, o AnoMes que será usados nas pesquisas
            'e o MesAno para ser mostrado ao usuário.
            
          %>
          <form method="post" action="srv_preco_pes.asp?i0=<%=Request("i0")%>#preco" name="pes_preco" onSubmit="return validarpesqPreco();">
          
                  <p>
                      <input type="hidden" name="codServico" maxlength="12" size="12" value="<%=Request("codServico")%>">
                      <input type="hidden" name="ca" maxlength="12" size="12" value="<%=Request("ca")%>">
                      
                      <b>Período:</b>
                      <%
                            sql_anomes = "SELECT anomes, Left(anomes,4) as Ano, Right(anomes,2) as Mes FROM banco.dbo.PrecoServico WHERE codservico = "& Request("codServico") &"-100000000 and year(GetDate())-left(anomes,4)<=5 order by anomes"
          
          					        set RS_anomes = Conn.Execute(sql_anomes)
                      %>
          					  <select name="mesAno">
              					  <%Do While Not RS_anomes.EOF%>
              					  	  <option value="<%=RS_anomes("anomes")%>" <%if Request("mesAno") = RS_anomes("anomes") then response.Write(" selected") end if%>><%=RS_anomes("Mes")&"/"&RS_anomes("Ano")%></option>
                					<%RS_anomes.MoveNext
                					Loop%>
          					  </select>
          					  
          					  <b>&nbsp;até&nbsp;</b>   
          					  
          					  <%RS_anomes.MoveFirst%>
          					  
          					  <select name="mesAnoFinal">
              					  <%Do While Not RS_anomes.EOF%>
              					  	    <option value="<%=RS_anomes("anomes")%>" <%if Request("mesAnoFinal") = RS_anomes("anomes") then response.Write(" selected") end if%>><%=RS_anomes("Mes")&"/"&RS_anomes("Ano")%></option>
                					<%RS_anomes.MoveNext
                					Loop%>
          
                					<%if Request("mesAnoFinal") = "" then 
                						response.Write("<script>document.pes_preco.mesAnoFinal.options[document.pes_preco.mesAnoFinal.length-1].selected = true;</script>") 
                					end if%>
          					
          					  </select>
          					  &nbsp;&nbsp;&nbsp;
          					  <button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                  </p>
                  
          </form>
          
          
          <!-------------------------------------------------------------------------------------------------->
          
          
          <% If Trim(Request("codServico")) <> "" Then  %>
               
              	<% sql = "EXEC pesServicoHana " & Request("codServico") %>
              	<% Set RSServico = Conn.Execute(sql) %>
                       
              	<% If Not RSServico.EOF Then %>
              	          <table class="table table-sm" width="100%">
                              <tr valign="middle" style="background-color:#396da0;color: #fff;"> 
                                	<td height="10px" colspan="2" align="left" id="td1">
                                		    Detalhes do serviço
                                	</td>
                              </tr> 
                              <tr valign="middle" bordercolor="#000099"> 
                                	<td height="20px" width="12%">
                                		<b>Grupo</b>
                                	</td>
                                	<td height="20px" width="88%">
                                		<% =RSServico("grupo") %>
                                	</td>
                              </tr>
                              <tr valign="middle" bordercolor="#000099"> 
                                	<td height="20px">
                                		<b>Subgrupo</b>
                                	</td>
                                	<td height="20px">
                                	   <% =RSServico("subgrupo") %>	
                                	</td>
                              </tr>
                              <tr valign="middle" bordercolor="#000099"> 
                                	<td height="20px">
                                		<b>Núm. Preço</b>
                                	</td>
                                	<td height="20px">
                                	   <% =RSServico("codServico") %>	
                                	</td>
                              </tr>
                              <tr valign="middle" bordercolor="#000099"> 
                                	<td height="20px">
                                		<b>Descrição</b>
                                	</td>
                                	<td height="20px">
                                	   <% =RSServico("descricao") %>	
                                	</td>
                              </tr>
                              <tr valign="middle" bordercolor="#000099"> 
                                	<td height="20px">
                                		<b>Descr. SiiS:</b>
                                	</td>
                                	<td height="20px">
                                	   <% =RSServico("DescrSiiS") %>	
                                	</td>
                              </tr>
                              <tr valign="middle" bordercolor="#000099"> 
                                	<td height="20px">
                                		<b>Unid. medida:</b>
                                	</td>
                                	<td height="20px">
                                	   <% =RSServico("UnidadeMedida") %>	
                                	</td>
                              </tr>
                              <!-----
                              <tr valign="middle" bordercolor="#000099"> 
                                	<td height="20px">
                                		<b>Tipo de serviço:</b>
                                	</td>
                                	<td height="20px">
                                	   <%' =RSServico("tipoServico") %>	
                                	</td>
                              </tr>
                              ------>
                          </table>
                          
              	<% End If %>
              	
              	<% RSServico.Close() %>
                
          <% End If %>
          
          <!-------------------------------------------------------------------------------------------------->
          
          <table width="100%"><tr><td align="center">
          <div style="width: 40%;height: 220px;overflow-y: scroll;" align="center">
                  <%
                  	' -------------------------------------------------------
                  	' AQUI INICIA O DISPLAY DOS DADOS RESULTANTES DA PESQUISA
                  	' v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v-v
                  	If (Trim(Request("codservico"))<>"") then
                      		sql	= "EXEC	lisPrecoServicoExtHana " & Request("codservico") & ","
                      		sql = sql &		"'" & Request("mesAno") & "',"
                      		sql = sql &		"'" & Request("mesAnoFinal") & "'"
                      		
                      		set	RSPrecoMes = Conn.Execute(sql)
                      		
                      		If Not RSPrecoMes.EOF Then
                                %>
                            
                            			<a name="preco">
                                <%
                            			'UltimaUN = ""
                            			PrecoInicial = 0
                            			PrecoAnterior = 0
                            			PrecoAtual = 0
                            			Desvio = 0
                                %>        
                                        <table width="100%" border="0  " height="60" cellspacing="2" cellpadding="2" bordercolor="#000099" bordercolordark="#000099" bordercolorlight="#000099" align="center">
                          						<tr valign="top" bgcolor="#FFFFFF" bordercolor="#000099"> 
                          							<td width="33%">
                          								<font size="2" face="Arial,	Helvetica, sans-serif"><b>Mês/Ano</b></font>
                          							</td>
                          							<td width="33%" align="right">
                          								<font size="2" color="#000000" face="Arial,	Helvetica, sans-serif">
                          								<b>Preço unitário</b></font>
                          							</td>
                          							<td width="34%" align="right">
                          								<font size="2" color="#000000" face="Arial,	Helvetica, sans-serif">
                          								<b>Desvio</b></font>
                          							</td>
                          						</tr>
                                                
                            	<%		Do While Not RSPrecoMes.EOF
                            				   ' if RSPrecoMes("UnidadeNegocio")<>UltimaUN then
                                        					   'if UltimaUN <> "" then Response.Write("</table><br>")
                                                				'	UltimaUn = RSPrecoMes("UnidadeNegocio")
                                                                
                                                            'Os início da tabela estava aqui antes do Hana
                                                          %>
                                                					
                                                    <%'end if %>
                                        
                                                    <% if ((RSPrecoMes("imprimir")) or (session("codgrupousuario") > 3)) then %>
                                                  				<tr bgcolor="#FFFFFF" bordercolor="#000099"> 
                                                  					<td>
                                                  						<font size="2" face="Arial,	Helvetica, sans-serif"><% =MesExtenso(RSPrecoMes("anomes"))%></font>
                                                  					</td>
                                                  					<td align="right">
                                                  						<font size="2" color="#000000" face="Arial,	Helvetica, sans-serif">
                                                  						<% If ( (CDbl(PrecoAnterior) = 0) and (CDbl(PrecoAtual) = 0) ) Then %>
                                                  							<% PrecoAnterior = CDbl(RSPrecoMes("precounitario")) %>
                                                  							<% PrecoInicial = PrecoAnterior %>
                                                  						<% Else %>
                                                  							<% PrecoAtual = CDbl(RSPrecoMes("precounitario")) %>
                                                  							<% Desvio = ( (PrecoAtual / PrecoAnterior ) - 1 ) * 100 %>
                                                  							<% PrecoAnterior = PrecoAtual %>
                                                  						<% End If %>
                                                  						<% =ConverteValor(RSPrecoMes("precounitario"),0) %></font>
                                                  					</td>
                                                  					<td align="right">
                                                  						<font size="2" color="#000000" face="Arial,	Helvetica, sans-serif">
                                                  						<% =Round(Desvio,2) %>%
                                                  						</font>
                                                  					</td>
                                                  				</tr>
                                                    <% end if %>
                                                    
                                                      <%
                                              				RSPrecoMes.MoveNext
                                  				
                                  			  Loop
                                  			  RSPrecoMes.Close
                                        %>
                                  			<tr>
                                  				<td colspan="3">
                                  					<table cellpadding="0" cellspacing="0" width="100%" border="0">
                                  					<tr>
                                  						<td align="left" width="50%">
                                  							<font size="2" color="#000000" face="Arial,	Helvetica, sans-serif">
                                  								<b>Acumulado</b>
                                  							</font>
                                  						</td>
                                  						<td align="right" width="50%">
                                  							<font size="2" color="#000000" face="Arial,	Helvetica, sans-serif">
                                  								<b><% =Round(( (PrecoAtual / PrecoInicial ) - 1 ) * 100,2) %>%</b>
                                  							</font>
                                  						</td>
                                  					</tr>
                                  					</table>
                                  				</td>
                                  			</tr>
                                  			</table>
                           <% End If %>
                  		
                  <% End If %>
          
          </div>
          </td></tr></table>
        
        </div>
        
    </div>



<% Conn.close %>

</body>
</html>