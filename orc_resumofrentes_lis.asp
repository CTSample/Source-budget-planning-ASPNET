<%'Response.Buffer = false%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

  <%Server.ScriptTimeout= 150000000%>
  <%Conn.CommandTimeOut = 150000000%>

<html>
<head>
<title>Pesquisa planilha para orçamento</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

<style>
#divAguarde {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 50%; 
        top: 60%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000; /* Faz com que fique sobre todos os elementos da página */
}

body {background-color:#fff;}

</style>
</head>

<body text="#000000" link="#000099" vlink="#990000" alink="#FF0000">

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


<div id="divAguarde" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
    <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
      <tr>
        <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
        <td>&nbsp;<i>Aguarde...</i></td>
      </tr>
    </table>                            
</div>


<table width="95%" border="0" align="center">
        <tr>
        	<td width="100%" align="center" colspan="2">
            		<table width="100%" border="0" align="center">
                		<tr>
                  			<td align="left"><img src="Img/logo.png" width="43px" height="63" border="0" alt></td>
                  			<td width="90%" align="center"><b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                  					<!-- Companhia de saneamento básico do estado de São Paulo - SABESP -->
                  					COMPANHIA DE SANEAMENTO BÁSICO DO ESTADO DE SÃO PAULO<br>
                  					PLANILHA PARA ORÇAMENTO DE OBRAS E SERVIÇOS<br>
                  					RESUMO GERAL DO ORÇAMENTO POR FRENTES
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
        
        <tr>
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


<table width="95%" CELLSPACING=0 border="0" align="center" style="BORDER: #000000 1px solid;">
      <tr style="background-color:#396da0; font-size:11px; color: #fff;" height="25">
      	<td width="8%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>ITEM</b>
      	</td>
      	<td width="80%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>ESPECIFICAÇÃO</b>
      	</td>
      	<td width="12%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
      		<b>PREÇO TOTAL</b>
      	</td>
      </tr>
      
      <!---JULIO - 01/03/2007----------------------------------------------------------->
      	<% Cor			= "#00C0FA" %>
      	<% SQL = "EXECUTE Crystal_Resumo1 " & CodOrcamento %>
      	<% Set RSPlan = CONN.Execute(SQL) %>
      
      	<%TotalPlan = 0%>
      	<%TotalFrente = 0%>
      	<%codfrente = 0%>
      
      	<%While Not RSPlan.eof%>
      		<%if codfrente <> RSPlan("CodFrente") then%>
      			<%if codfrente <> 0 then%>
      				<tr bgcolor="<% =Cor %>" >
      					<td align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=codfrente%>000000</td>
      					<td style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=nomefrente%></td>
      					<td align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if request("TipoPrint")=0 then response.Write(FormatNumber(TotalFrente,2)) else response.Write("&nbsp") end if%></td>
      				</tr>
      			<%end if%>
      		<%	codfrente = RSPlan("CodFrente")
      			nomefrente = RSPlan("NomeFrente")
      			TotalFrente = CDbl(RSPlan("Total"))
      			If Cor = "#00C0FA" Then
      				 Cor = "#FFFFFF" 
      			 Else 
      				 Cor = "#00C0FA" 
      			 End If 
      		else
      			TotalFrente = TotalFrente + CDbl(RSPlan("Total"))
      		end if%>
      		
      		<%if VarType(RSPlan("total")) = 14 then
      				TotalPlan = TotalPlan + CDbl(RSPlan("total"))
      		end if%>
      	<%  
      	RSPlan.MoveNext
      	Wend
      	%>
      	<tr bgcolor="<% =Cor %>">
      		<td align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=codfrente%>000000</td>
      		<td style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=nomefrente%></td>
      		<td align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if request("TipoPrint")=0 then response.Write(FormatNumber(TotalFrente,2)) else response.Write("&nbsp") end if%></td>
      	</tr>
      	
      	<tr bgcolor="#FEF9B1">
      		<td style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;" colspan="2" align="right"><b>Total da Planilha</b></td>
      		<td style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;" align="right"><b><%if Request.QueryString("TipoPrint")=0 then Response.Write(FormatNumber(TotalPlan,2)) else response.write "&nbsp" end if%></b></td>
      	</tr>
      <!-------------------------------------------------------------------------------->
      
</table>
      
      
<% CONN.Close %>

<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/DataAtual.inc"-->
<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/ConverteValor.inc"-->
<!-------------------------------------------------------------------------------------------------->


<!--DESCARREGA O "AGUARDE"--------------------------------->
<script>
    var conteudo = document.getElementById("divAguarde");
    conteudo.style.display = "none";
</script>


</body>
</html>