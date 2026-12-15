<!--#include file="include/DBConnect.inc"-->

<%'--------------------------------------------------------------------------------------------------
  '	Descrição.: Listagem dos precos e desvios dos ultimos 12 meses
  '------------------------------------------------------------------------------------------------%>

<html>
<head>
	<title></title>
	
<!--#include file="include/ConverteValor.inc" -->
<!--#include file="include/MesExtenso.inc" -->

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

<style>
img.imagem {
    max-width: 230px;
    max-height: 350px;
}

img{transition: all 0.5s;}

img:hover{transform: scale(1.18);}
</style>

</head>

<body>


    <%Session("menu") = "Insu"%>
    <!--#include file="_menu.asp"-->
    

    <div style="background-color:#fff;width: 80%;align:center;height: 90%;margin: auto;border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; border-top-right-radius:20px;border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Pesquisa de Insumos
        </div>
        
        <div style="background-color:#fff;padding: 10px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
              <table width="95%" align="center" border="0">
                    <tr>
                          <td align="center">
                      
                                <% CodInsumo	= Request("CodInsumo") %>
                                <% AnoMes		= Request("AnoMes") %>
                                
                                <% sql = "EXEC pesInsumo2 '" & CodInsumo & "'" %>
                                <% Set RSInsumo = Conn.Execute(sql) %>
                                
                                <%  '24/11/10 - Julio - Se a consulta retornar vazio.  '----------------------------------------------------------------------------------------------- %>
                                <%if ((not RSInsumo("imprimir")) and (session("codgrupousuario") < 4)) then%>
                                
                                        <table class="table  table-sm" width="400" border="1" cellpadding="1" cellspacing="2" bordercolordark="#0000CC" bordercolorlight="#9999FF" bordercolor="#000099">
                                        			<tr bordercolor="#000099" bgcolor="#FFFFFF"> 
                                          				<td height="10" colspan="2" align="left">
                                          					<font face="Arial,	Helvetica, sans-serif" color="#000066" size="2">
                                          					Não há preço de insumo com os critérios pesquisados!</font>
                                          				</td>
                                        			</tr>
                                        </table>
                                        
                                <%else%>
                                         
                                        <table class="table table-sm" width="100%">
                                              <tr style="background-color:#396da0;color: #fff;"> 
                                                	<td height="10" colspan="2" align="left" id="td1">
                                                		    Detalhes do insumo
                                                	</td>
                                              </tr>
                                              
                                              <tr valign="middle" bordercolor="#000099"> 
                                                	<td height="20" width="15%" id="td2">
                                                		<b>Código</b>
                                                	</td>
                                                	<td height="20" id="td2" width="85%">
                                                		<% =RSInsumo("Codigo") %> 
                                                	</td>
                                              </tr>
                                              
                                              <tr valign="middle"> 
                                                	<td height="20" id="td2">
                                                		<b>Descrição:</b>
                                                	</td>
                                                	<td height="20" id="td2">
                                                		<% =RSInsumo("descricao") %></font>
                                                	</td>
                                              </tr>
                                              
                                              <tr valign="middle"> 
                                                	<td height="20" id="td2">
                                                		<b>Unid. de Medida:</b>
                                                	</td>
                                                	<td height="20" id="td2">
                                                		<% =RSInsumo("UnidadeMedida") %>
                                                	</td>
                                              </tr>
                                              
                                        </table>
                                        
                                        
                                        
                                        
                                        
                                        
                                        <% MyDate		= Right(AnoMes,2) & "/01/" & Left(AnoMes,4) %>
                                        <% MyDate		= CDate(MyDate) - 365 %>
                                        <% AnoMesIni	= Year(MyDate) %>
                                        <% If (Len(Month(MyDate))) = 1 Then %>
                                        	<% AnoMesIni = AnoMesIni & "0" & Month(MyDate) %>
                                        <% Else %>
                                        	<% AnoMesIni = AnoMesIni & Month(MyDate) %>
                                        <% End If  %>
                                        
                                        
                                        <% 'Julio - 24/08/06
                                        SQL = "EXECUTE lisPrecoInsumoExt2 '" & Request("codInsumo") & "','" & AnoMesIni & "','" & AnoMes & "'"%>
                                        <% set RSPrecoMes = Conn.Execute(sql) %>
                                        <% If Not RSPrecoMes.EOF Then %>
                                        
                                        	<% PrecoInicial		= 0 %>
                                        	<% PrecoAnterior	= 0 %>
                                        	<% PrecoAtual		= 0 %>
                                        	<% Desvio			= 0 %>
                                        	
                                        	  <table width="100%"> 
                                        	     <tr>
                                        	         <td width="25%" align="center">
                                        	               <% if IsNull(RSInsumo("Imagem")) then %>
                                        	                   <img src="img/insumos/semimagem.jpg" class="imagem">
                                        	               <%else%>
                                        	                   <img src="img/insumos/<% =RSInsumo("Imagem") %>" class="imagem">
                                        	               <%end if%>
                                        	         </td>
                                        	         <td width="30%">
                                                      		<table class="table table-sm table-hover" width="100%">
                                                      		      <thead>
                                                                  		<tr style="background-color:#396da0;color: #fff;" height="29px">
                                                                      			<td colspan="3" align="left" id="td1">
                                                                      					 Período: <% =Right(AnoMesIni,2) & "/" & Left (AnoMesIni,4) & " - " & Right(AnoMes,2) & "/" & Left(AnoMes,4) %>
                                                                      			</td>
                                                                  		</tr>
                                                                  		<tr>
                                                                      			<td width="33%" id="td2" align="left">
                                                                      				    <b>Mês/Ano</b>
                                                                      			</td>
                                                                      			<td width="33%" id="td2" align="right">
                                                                      				    <b>Preço unitário</b>
                                                                      			</td>
                                                                      			<td width="34%" id="td2" align="right">
                                                                      				    <b>Desvio</b>
                                                                      			</td>
                                                                  		</tr>
                                                            		</thead>
                                                            		
                                                            		<tbody>
                                                      
                                                                    	<% Do While Not RSPrecoMes.EOF %>
                                                                      		<tr height="20px">
                                                                          			<td id="td2">
                                                                          				<% =MesExtenso(RSPrecoMes("anomes"))%>
                                                                          			</td>
                                                                          			<td id="td2" align="right">
                                                                              				<% If ( (CDbl(PrecoAnterior) = 0) and (CDbl(PrecoAtual) = 0) ) Then %>
                                                                              					<% PrecoAnterior = CDbl(RSPrecoMes("precounitario")) %>
                                                                              					<% PrecoInicial = PrecoAnterior %>
                                                                              				<% Else %>
                                                                              					<% PrecoAtual = CDbl(RSPrecoMes("precounitario")) %>
                                                                              					<% Desvio = ( (PrecoAtual / PrecoAnterior ) - 1 ) * 100 %>
                                                                              					<% PrecoAnterior = PrecoAtual %>
                                                                              				<% End If %>
                                                                              				<% =ConverteValor(RSPrecoMes("precounitario"),0) %>
                                                                          			</td>
                                                                          			<td align="right" id="td2">
                                                                          				<% =Round(Desvio,2) %>%
                                                                          			</td>
                                                                      		</tr>
                                                                    		<% RSPrecoMes.MoveNext %>
                                                                    	<% Loop %>
                                                                    	<% RSPrecoMes.Close %>
                                                              	</tbody>
                                                      
                                                                <thead>
                                                                  		<tr>
                                                                      			<td colspan="3">
                                                                          				<table cellpadding="0" cellspacing="0" width="100%" border="0">
                                                                          				      <thead>
                                                                                      				<tr height="28px">
                                                                                        					<td align="left" width="50%" id="td2">
                                                                                        							<b>Acumulado</b>
                                                                                        					</td>
                                                                                        					<td align="right" width="50%" id="td2">
                                                                                        							<% If PrecoAtual = 0 or PrecoInicial = 0 Then %>
                                                                                        								-- %
                                                                                        							<% Else %>
                                                                                        								<b><% =Round(((PrecoAtual / PrecoInicial ) - 1 ) * 100,2) %>%</b>
                                                                                        							<% End If %>
                                                                                        					</td>
                                                                                      				</tr>
                                                                                				</thead>
                                                                          				</table>
                                                                      			</td>
                                                                  		</tr>
                                                            		</thead>
                                                      		</table>
                                                   </td>
                                                   <td width="1%">
                                                    &nbsp;
                                                   </td>
                                                   <% if ((RSInsumo("Detalhamento") <> null) or (RSInsumo("Detalhamento") <> "")) then%>
                                                       <td width="44%" align="center" valign="top">
                                                            <div data-offset="0" style="width: 100%;height: 330px;overflow-y: scroll;">
                                            	               <table width="100%">
                                                          		      <thead>
                                                                      		<tr style="background-color:#396da0;color: #fff;position: sticky;top: 0;" height="29px">
                                                                          			<td align="left" id="td1">
                                                                          				Detalhamento	 
                                                                          			</td>
                                                                      		</tr>
                                                                		</thead>
                                                                		
                                                                		<tbody>
                                                                            <tr height="100px">
                                                                          			<td align="left" style="font-size:13px;">
                                                                          					 <%=RSInsumo("Detalhamento")%>
                                                                          			</td>
                                                                      		</tr>
                                                                        </tbody>
                                                                </table>
                                                            </div>
                                            	         </td>
                                                     <%end if%>
                                               </tr>
                                            </table>
                                        		
                                        <% Else %>
                                        
                                        		<table class="table  table-sm" width="400" border="1" cellpadding="1" cellspacing="2" bordercolordark="#0000CC" bordercolorlight="#9999FF" bordercolor="#000099">
                                          			<tr bordercolor="#000099" bgcolor="#FFFFFF"> 
                                            				<td height="10" colspan="2" align="left">
                                            					<font face="Arial,	Helvetica, sans-serif" color="#000066" size="2">
                                            					Não há preço de serviço com os critérios pesquisados!</font>
                                            				</td>
                                          			</tr>
                                        		</table>
                                        		
                                        <% End If %>
                                
                                
                                <%end if%>
                                
                               
                               
                                <div align="right">
                                      <a href="javascript:history.back();" class="btn btn-primary btn-sm">Voltar</a>
                                </div>
                               
                                
                          <td>
                    </tr>
              </table>
              <% '=RSInsumo("Detalhamento") %>
        </div>
        
    </div>
	
    
<% RSInsumo.Close() %>
<% Conn.close %>

</body>
</html>