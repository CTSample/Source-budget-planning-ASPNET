<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
Server.ScriptTimeout=30500000
%>


<html>
<head>
<title>Participação dos serviços no orçamento</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

<style>

body {background-color:#fff;}

</style>

</head>

<body>

<% CodOrcamento = Request("CodOrcamento") %>
<% CodUN 		= Session("codUN") %>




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










<table width="95%" border="0" align="center">
        <tr>
        	<td width="100%" align="center" colspan="2">
            		<table width="100%" border="0" align="center">
            		<tr>
              			<td width="10%" align="left"><img src="Img/logo.png" width="43px" height="63" border="0" alt></td>
              			<td width="90%" align="center"><b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
              					COMPANHIA DE SANEAMENTO BÁSICO DO ESTADO DE SÃO PAULO<br>
              					PLANILHA PARA ORÇAMENTO DE OBRAS E SERVIÇOS<br>
              					PARTICIPAÇÃO DOS SERVIÇOS NO ORÇAMENTO
              				</font></b>
              			</td>
            		</tr>
            		<tr>
              			<td colspan="2" align="right" width="100%">
              				<b><font face="Arial, Helvetica, sans-serif" size="1" color="#000000">
              					DATA: <% =DataAtual() %>
              				</font></b>
              			</td>
            		</tr>
            		</table>
        	</td>
        </tr>
        
        <tr>
        	<td width="13%" align="left">
        		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000000">
        			OBJETO
        		</font></b>
        	</td>
        	<td width="87%" align="left">
        		<% SQL = "EXECUTE PesOrcamento " & CodOrcamento %>
        		<% Set RSOrcamento = CONN.Execute(SQL) %>
        		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
        			<% =RSOrcamento("Descricao") %>
        		</font></b>
        	</td>
        </tr>
        
        <tr>
        	<td align="left">
        		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000000">
        			DATA I0
        		</font></b>
        	</td>
        	
        	<td align="left">
        		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
        			<% =Right(RSOrcamento("DataI0"),2) & "/" & Left(RSOrcamento("DataI0"),4) %>
        		</font></b>
        	</td>
        </tr>
        
        <tr >
        	<td align="left">
        		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000000">
        			UNIDADE DE NEGÓCIO
        		</font></b>
        	</td>
        	<td align="left">
        		<%if not isnull(RSOrcamento("CodAdmin")) then%>
        		<% SQL = "EXECUTE pesUnidadeNegocio " & RSOrcamento("CodAdmin") %>
        		<% Set RSUnidadeNegocio = CONN.Execute(SQL) %>
        		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
        			<% =RSUnidadeNegocio("Nome") %>
        		</font></b>
        		<% RSUnidadeNegocio.Close %>
        	<%else%>
        	<%end if%>
        	</td>
        </tr>
</table>


<br>
<% RSOrcamento.Close %>



<table width="95%" border="0" align="center">
      <tr style="background-color:#396da0; font-size:14px; color: #fff;" height="35px">
      	<td width="10%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>N. PREÇO</b>
      	</td>
      	<td width="52%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>ESPECIFICAÇÃO</b>
      	</td>
      	<td width="8%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>UNID.</b>
      	</td>
      	<td width="15%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>PREÇO TOTAL</b>
      	</td>
      	<td width="15%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>PARTICIPAÇÃO </b>
      	</td>	
      </tr>
      
      <% Total		= 0 %>
      <% Total2		= 0 %>
      <% PesoTotal	= 0 %>
      <% Cor		= "#B7FFB7" %>
      <% Cont = 0%>
      
      <% 
      SQL = "EXECUTE pesParticipacaoServico " & CodOrcamento
       Set RSParticipacaoServico = CONN.Execute(SQL) 
      
      If Not RSParticipacaoServico.EOF Then 
      	 'For i=1 to 2 
      	 '	 If Not IsNull(RSParticipacaoServico("Valor")) Then 
      			 'Total = CDbl(Total) + CDbl(RSParticipacaoServico("Valor")) 
      	'	 End If 
      	'	 RSParticipacaoServico.MoveNext 
      	 'Next 
      %>
      	
      	
      	  <% 
          Do While Not RSParticipacaoServico.EOF
             
             Cont = Cont + 1
             
             if Cont < 3 then
                If Not IsNull(RSParticipacaoServico("Valor")) Then
                    Total = CDbl(Total) + CDbl(RSParticipacaoServico("Valor"))
                end if
             else
             %>
             
               <tr bgcolor="<% =Cor %>">
            			<td align="center" valign="top" style="border-right: #000000 1px solid;border-left: #000000 1px solid;border-bottom: #000000 1px solid;">
            			    <b><% =RSParticipacaoServico("CodServico") %></b>
            			</td>
            			<td  align="left" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
            				  <b><% =RSParticipacaoServico("Nome") %></b>
            			</td>
            			<td align="center" valign="bottom" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
            				<b>
            				<% SQL = "EXECUTE pesUnidadeMedidaServico '" & RSParticipacaoServico("CodServico") & "'" %>
            				<% Set RSUMServico = CONN.Execute(SQL) %>
            				<% If not RSUMServico.EOF Then %>
            					<% =RSUMServico("Nome") %>
            					<% RSUMServico.Close %>
            				<% Else %>
            					<% RSUMServico.Close %>
            					<% SQL = "EXECUTE pesUnidadeMedidaSE '" & RSParticipacaoServico("CodServico") & "'," & CodOrcamento %>
            					<% Set RSUMServicoE = CONN.Execute(SQL) %>
            					<% =RSUMServicoE("Nome") %>
            					<% RSUMServicoE.Close %>
            				<% End If %>
            				</b>
            			</td>
            			<td align="right" valign="bottom" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
            				<b>
            					<% = FormatNumber(convertevalor(RSParticipacaoServico("Valor"),2)) %>
            				</b>
            			</td>
            			<td align="right" valign="bottom" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
            				<b>
            					<% Peso = ConverteValor(Round((CDbl(RSParticipacaoServico("Valor")) * 100) / CDbl(Total),4),4 ) %>
            					<% =ConverteValor(Round((CDbl(RSParticipacaoServico("Valor")) * 100) / CDbl(Total),4),4 ) %>%
            					<% PesoTotal = CDbl(PesoTotal) + Peso %>
            					
            				</b>
            			</td>
            	</tr>	    
             
             <%
                 If Cor = "#B7FFB7" Then 
          			   Cor = "#FFFFFF" 
          		   Else 
          			   Cor = "#B7FFB7" 
          		   End If     
                    
             end if 
             %>
      		
          	
      		<% RSParticipacaoServico.MoveNext %>
      	<% Loop %>
      	<tr style="background-color:#396da0; font-size:14px; color: #fff;" height="35px">
      		<td width="70%" align="right" valign="middle" colspan="3" style="border-right: #000000 1px solid;border-left: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>TOTAL</b>
      		</td>
      		<td width="15%" align="right" valign="middle" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      			<b><% =FormatNumber(ConverteValor(Total,2)) %></b>
      		</td>
      		<td width="15%" align="right" valign="middle" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      			<b><% =ConverteValor((PesoTotal),0) %></b>
      		</td>
      	</tr>		
      
      <% End If %>
      <% RSParticipacaoServico.Close %>
</table><br>



<% CONN.Close %>

<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/DataAtual.inc"-->
<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/ConverteValor.inc"-->
<!-------------------------------------------------------------------------------------------------->





</body>
</html>