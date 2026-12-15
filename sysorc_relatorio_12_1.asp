<%Response.Buffer=True%>

<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->

<HTML>
<HEAD>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

<style>

body {background-color:#fff;}

</style>

<script>
function imprimir()
{
window.print();
}
</script>

</HEAD>
<BODY>

<%
CodOrcamento = request("codorcamento")
CodUN = Session("codUN")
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


      <%
      
      SET RsL=server.CreateObject("adodb.recordset")
      SET RsL=conn.execute("select descricao, datai0 from orcamento where codorcamento="& request("codorcamento"))
      
      SET Rs=server.CreateObject("adodb.recordset")
      SET Rs=conn.execute("ListaPrecosOfertadosCP "& request("codorcamento") & ", " & rsl("datai0"))
      %>
      
      <%
      If Rs.BOF and Rs.EOF then
      %>
      
          Preços não Encontrados
      
      <%else%>
      
      
            <table width="95%" border="0" align="center">
                    <tr>
                    	<td width="100%" align="center" colspan="2">
                        		<table width="100%" border="0" align="center">
                        		<tr>
                          			<td width="10%" align="left"><img src="Img/logo.png" width="43px" height="63" border="0" alt></td>
                          			<td width="90%" align="center"><b><font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                          					COMPANHIA DE SANEAMENTO BÁSICO DO ESTADO DE SÃO PAULO<br>
                          					PLANILHA PARA ORÇAMENTO DE OBRAS E SERVIÇOS<br>
                          					LISTA DOS SERVIÇOS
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
                	<td width="10%" align="center" style="border-right: #000000 1px solid;border-left: #000000 1px solid;border-bottom: #000000 1px solid;">
                		<b>N. PREÇO</b>
                	</td>
                	<td width="67%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                		<b>ESPECIFICAÇÃO</b>
                	</td>
                	<td width="8%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                		<b>UNID.</b>
                	</td>
                	<td width="15%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                		<b>PREÇO UNIT.</b>
                	</td>
                </tr>

              	<%do while not Rs.EOF%>
                	<tr>
                	<td align="center" style="border-right: #000000 1px solid;border-left: #000000 1px solid;border-bottom: #000000 1px solid;"><%=Rs("Codigo")%></td>
                	<td style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=Rs("Descricao")%></td>
                	<td align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=Rs("Unidade")%></td>
                	<td align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%=FormatNumber(Rs("precounitario"))%></td>
                	</tr>
              	<%Rs.MoveNext%>
              	<%loop%>
            </table>
            
            <br><br><br><br>
                  
      <%end if%>
      
      
      <%RsL.Close()%>
      <%Rs.Close()%>
      
      
<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/DataAtual.inc"-->
<!-------------------------------------------------------------------------------------------------->



</BODY>
</HTML>

