<!--#include file="include/DBConnect.inc"-->
    
<%

Session.LCID = 1046

Response.Buffer = false                                                                                          


CodOrcamento = Request("CodOrcamento") 
CodUN 		= Session("codUN") 

%>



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
  
  <%Server.ScriptTimeout= 1500%>
  <%Conn.CommandTimeOut = 1500%>
  
<!--#include file="include/ASPTimeOut.inc" -->
  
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



<script>
function recalcular() {

    let linhas = document.querySelectorAll(".linhaItem");

    let totalSemPercentual = 0;

    linhas.forEach(linha => {

        let total = parseFloat(linha.dataset.total.replace(/\./g, '').replace(',', '.'));
          
        let perc = linha.querySelector(".percentual").value;
          
        if (!perc) {
            if (!Number.isNaN(total)) {
              totalSemPercentual += total;
            }
        }

    });

    document.getElementById("totalGeral").innerHTML =
        totalSemPercentual.toLocaleString('pt-BR', {
            minimumFractionDigits: 2
        });

    linhas.forEach(linha => {

        let totalOriginal = parseFloat(linha.dataset.total.replace(/\./g, '').replace(',', '.'));

        let perc = parseFloat(
            linha.querySelector(".percentual").value || 0
        );
             
             
        let valorRateio =
            totalSemPercentual * (perc / 100);

        let diferenca =
            totalOriginal - valorRateio;


        if (totalOriginal) {
            if (perc) {
                linha.querySelector(".valorRateio").innerHTML =
                    valorRateio.toLocaleString('pt-BR', {
                        minimumFractionDigits: 2
                    });
            }else{
                linha.querySelector(".valorRateio").innerHTML =
                    totalOriginal.toLocaleString('pt-BR', {
                        minimumFractionDigits: 2
                    });
            }
        }

        //linha.querySelector(".diferenca").innerHTML =
        //    diferenca.toLocaleString('pt-BR', {
        //        minimumFractionDigits: 2
        //    });

    });
}

document.addEventListener("change", function(e){

    if(e.target.classList.contains("percentual")){
        recalcular();
    }

});
</script>


</head>

<body text="#000000" link="#000099" vlink="#990000" alink="#FF0000">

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
            			<td width="10%" align="left"><img src="Img/logo.png" width="43px" border="0" alt></td>
            			<td width="90%" align="center"><b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
            					<!-- Companhia de saneamento básico do estado de São Paulo - SABESP -->
            					COMPANHIA DE SANEAMENTO BÁSICO DO ESTADO DE SÃO PAULO<br>
            					PLANILHA PARA ORÇAMENTO DE OBRAS E SERVIÇOS<br>
            					PLANILHA COMPLETA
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
    	<td width="10%" align="left">
    		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000000">
    			OBJETO
    		</font></b>
    	</td>
    	<td width="90%" align="left">
    		<% SQL = "EXECUTE PesOrcamento " & CodOrcamento %>
    		<% Set RSOrcamento = CONN.Execute(SQL) %>
    		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
    			<% =RSOrcamento("Descricao") %>
    		</font></b>
    	</td>
    </tr>
    
    <tr>
    	<td><b><font face="Arial, Helvetica, sans-serif" size="2" color="#000000">
    	LICITAÇÃO</b></td>
    	<%
    	if rsorcamento("codlicitacao")<>"" then
    	set rslicit=conn.Execute("select numero from sysorclicitacao where id='"& rsorcamento("codlicitacao") &"'")
    	%>
    	<td><b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
    	<%=rslicit("numero")%></b></td>
    	<%rslicit.close%>
    	<%else%>
    	<td></td>
    	<%end if%>
    </tr>
    
    <tr>
    	<td width="10%" align="left">
    		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000000">
    			DATA I0
    		</font></b>
    	</td>
    	<td width="90%" align="left">
    		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
    			<% =Right(RSOrcamento("DataI0"),2) & "/" & Left(RSOrcamento("DataI0"),4) %>
    		</font></b>
    	</td>
    </tr>
    
    <tr>
    	<td width="10%" align="left">
    		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000000">
    			UNID. ADM.
    		</font></b>
    	</td>
    	<td width="90%" align="left">
    		<%if not isnull(RSOrcamento("CodAdmin")) then%>
    		<% 'SQL = "EXECUTE pesUnidadeNegocio " & RSOrcamento("CodAdmin") %>
    		<% 'Set RSUnidadeNegocio = CONN.Execute(SQL) %>
    		<b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
    		    <%=RSOrcamento("UNAdmin")%>
    			<%'' =RSUnidadeNegocio("Nome") %>
    		</font></b>
    		<% 'RSUnidadeNegocio.Close %>
    	<%else%>
    	<%end if%>
    	</td>
    </tr>
</table>


<br>


<table width="95%" CELLSPACING=0 align="center" style="BORDER: #000000 1px solid;">
<tr style="background-color:#396da0; font-size:11px; color: #fff;" height="25">
	<td width="5%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
		<b>ITEM</b>
	</td>
	<td width="43%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
		<b>ESPECIFICAÇÃO</b>
	</td>
	<td width="5%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
		<b>Nº PREÇO</b>
	</td>
	<td width="7%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
		<b>UNID.</b>
	</td>
	<td width="5%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
		<b>QUANT.</b>
	</td>
	<td width="5%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
		<b>UNITÁRIO</b>
	</td>	
	<td width="10%" align="center" style="border-bottom: #000000 1px solid;">
		<b>TOTAL</b>
	</td>
    <td width="10%" align="center" style="border-bottom: #000000 1px solid;">
		<b>%</b>
	</td>
    <td width="5%" align="center" style="border-bottom: #000000 1px solid;">
		<b>RATEIO</b>
	</td>
    <td width="5%" align="center" style="border-bottom: #000000 1px solid;">
		<b>DIFER</b>
	</td>
</tr>

<!---JULIO - 07/08/2006----------------------------------------------------------->
  <%'' SQL = "EXECUTE pesPlanilha8CASAS " & CodOrcamento & ",'%'"%>
  <% SQL = "EXECUTE pesPlanilha " & CodOrcamento & ",'%'"%>
	<% Set RSPlan = CONN.Execute(SQL) %>

	<%TotalGrupo = 0%>
	<%TotalFrente = 0%>
	<%TotalPlan = 0%>

	<%While Not RSPlan.eof%>            
		<%
			GrupoAtual = Left(RSPlan("codfrente"),4)
			FrenteAtual = Left(RSPlan("codfrente"),2)
			
		%>
		<tr 
			<%if Right(RSPlan("codfrente"),6) = "000000" then%>
				bgcolor="#00C0FA" 
			<%elseif Right(RSPlan("codfrente"),4) = "0000" then%>
				bgcolor="#00EFFA"
			<%elseif Right(RSPlan("codfrente"),2) = "00" then%>
				bgcolor="#CAEFFA"
			<%end if%>
            
            class="linhaItem" data-total="<%=RSPlan("total")%>"
		>
			<td align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=RSPlan("codfrente")%></td>
			<td style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=Replace(RSPlan("Descricao"),"POLL","""")%></td>
			<td align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if LEN(Trim(RSPlan("codservico"))) > 0 then response.write RSPlan("codservico") else response.write "&nbsp" end if%></td>
			<td align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if Trim(RSPlan("nomeum")) <> "" then response.write RSPlan("nomeum") else response.write "&nbsp" end if%></td>
			<td align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if Trim(RSPlan("quant")) <> "" then response.write FormatNumber(RSPlan("quant"),2) else response.write "&nbsp" end if%></td>
			<td align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if (Trim(RSPlan("precounitario")) <> "") and (Request.QueryString("TipoPrint")=0) then response.write FormatNumber(RSPlan("precounitario"),2) else response.write "&nbsp" end if%></td>
			<td align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if (Trim(RSPlan("total")) <> "") and (Request.QueryString("TipoPrint")=0) then response.write FormatNumber(RSPlan("total"),2) else response.write "&nbsp" end if%></td>
			<%if VarType(RSPlan("total")) = 14 then
				TotalGrupo = TotalGrupo + CDbl(RSPlan("total"))
				TotalFrente = TotalFrente + CDbl(RSPlan("total"))
				TotalPlan = TotalPlan + CDbl(RSPlan("total"))
			end if%>
            
            
              <td>
                <select class="percentual">
                    <option value=""></option>
                    <option value="2">2%</option>
                    <option value="5">5%</option>
                    <option value="10">10%</option>
                    <option value="15">15%</option>
                </select>
              </td>
              <td class="valorRateio"></td>
              <!----------
              <td class="diferenca"></td>
              ------------>
		</tr>
	
    
    <%  
	RSPlan.MoveNext%>
        <!--------------------
		<%if not RSPlan.EOF then%>
			<%if (Left(RSPlan("codfrente"),4) <> GrupoAtual) and (Right(GrupoAtual,2) <> "00") then%>
					<tr bgcolor="#FEF9B1">
						<td colspan="5" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b>Total do Grupo</b></td>
						<td colspan="2" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b><%if Request.QueryString("TipoPrint")=0 then Response.Write(FormatNumber(TotalGrupo,2)) else response.write "&nbsp" end if%></b></td>
					</tr>
				<%TotalGrupo = 0%>
			<%end if%>
			
			<%if (Left(RSPlan("codfrente"),2) <> FrenteAtual) then%>
					<tr bgcolor="#FEF9B1">
						<td colspan="5" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b>Total da Frente</b></td>
						<td colspan="2" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b><%if Request.QueryString("TipoPrint")=0 then Response.Write(FormatNumber(TotalFrente,2)) else response.write "&nbsp" end if%></b></td>
					</tr>
				<%TotalFrente = 0%>
			<%end if%>
		<%end if%>
        --------------------->
	<%
	Wend
	%>
   

    <!--------------------
	<tr bgcolor="#FEF9B1">
		<td colspan="5" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b>Total do Grupo</b></td>
		<td colspan="2" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b><%if Request.QueryString("TipoPrint")=0 then Response.Write(FormatNumber(TotalGrupo,2)) else response.write "&nbsp" end if%></b></td>
	</tr>
			
	<tr bgcolor="#FEF9B1">
		<td colspan="5" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b>Total da Frente</b></td>
		<td colspan="2" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><b><%if Request.QueryString("TipoPrint")=0 then Response.Write(FormatNumber(TotalFrente,2)) else response.write "&nbsp" end if%></b></td>
	</tr>
    ---------------------->
		
	<tr bgcolor="#FEF9B1">
		<td class="PlanBR" colspan="5" align="right"><b>Total da Planilha</b></td>
		<td class="PlanB" colspan="2" align="right"><b><%if Request.QueryString("TipoPrint")=0 then Response.Write(FormatNumber(TotalPlan,2)) else response.write "&nbsp" end if%></b></td>
        <td id="totalGeral"></td>
	</tr>
	
<!-------------------------------------------------------------------------------->

</table><br>

<table border="0" align="right">
<tr>
	<td align="right">
	<!------------
	<a href="javascript:window.print()">
	<img src="img/btimprim.gif" border="0" ></a>
	-------------->
	</td>
	<td align="right">
		<!------------
    <a href="javascript:window.close();">
		<img src="img/btfechar2.gif" border="0" alt WIDTH="68" HEIGHT="16"></a>
		-------------->
	</td>
	
	<%'if Request.QueryString("TipoPrint")=0 then%>
	<!------------
	<td align="right"><font size="-2" face="verdana">
	<a href="orc_resumoservicos_lis.asp?Codorcamento=<%=codorcamento%>&TipoPrint=1">
	Planilha sem pre&ccedil;o</a></font>
	-------------->
	</td>
	<%'else%>
	<!------------
	<td align="right"><font size="-2" face="verdana">
	<a href="orc_resumoservicos_lis.asp?Codorcamento=<%=codorcamento%>&TipoPrint=0">
	Planilha com pre&ccedil;o</a></font>
	</td>
	-------------->
	<%'end if%>
</tr>
</table>

<br><br>

<% RSOrcamento.Close %>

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
