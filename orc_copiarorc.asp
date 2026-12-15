<%@ Language=VBScript %>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'criado por Andre de Mendonça Melim - 29/08/2002
'Atualizado por Julio Cesar - 17/09/2012
%>
<HTML>
<HEAD>
<META NAME="GENERATOR" Content="Microsoft Visual Studio 6.0">

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

<style>
  p {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#330099";font-size:17px;}
</style>

<script>
<!--
function checa()
{
if (form1.novadescricao.value=="")
	{
	alert("Digite o nome para a nova planilha");
	form1.novadescricao.focus();
	return(false);
	}
return(true);
}
-->
</script>
</HEAD>

<BODY>


    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
                      <!--Julio - 03/10/06----------------------------------
                    	 BLOQUEIO ACESSO NÃO AUTORIZADO-->
                      <%
                      CodOrcamento = request("codorcamento")
                      
                      if CodOrcamento = "" then
                    	 CodOrcamentoTemp = 0
                      else
                    	 CodOrcamentoTemp = CodOrcamento
                      end if
                    
                      %>
                    
                      <!--#include file="include/bloqueio.asp"-->
                    
                      <!---------------------------------------------------->
    
    <div style="background-color:#fff;width: 70%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Planilha para Orçamento
        </div>
        
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;">
              <table width="100%"><tr><td align="center" valign="middle" style="background-color:#396da0; color: #fff;height: 35px;">
              	 Cópia de planilha
              </td></tr></table>
                
              <%set rs = conn.Execute("select descricao from Orcamento where codorcamento=" & request("codorcamento"))%>
              
              <table width="100%" border="1">
                  <tr height="100px">
                      <td width="15%">
              	          &nbsp;&nbsp;<b>Planilha Base:</b>
                      </td>
                      <td width="85%">
                           <%=request("codorcamento") &" - "& rs("descricao")%>
                      </td>
                  </tr>
              </table>
              
              
              <form name="form1" action="orc_copiarorc_sql.asp" onSubmit="return checa()">
              
                    <input type="hidden" name="codorcamento" value="<%=request("codorcamento")%>">
              
                    <table width="100%" border="1">
                        <tr height="100px">
                            <td style="padding: 20px">
                    	           <div class="form-group">
                                    <label for="novadescricao">Objeto da nova Planilha:</label>
                                    <input type="text" class="form-control" required name="novadescricao" placeholder="Digite o objeto da nova planilha">
                                </div>
                                
                                    
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <table width="100%" border="0">
                                  <tr>	
                        		          <td width="70%" style="padding: 20px">
                        		              <input type="checkbox" name="zero">&nbsp;&nbsp;<b>zerar quantidades</b>
                                      </td> 
                                      <td width="15%" align="right" >
                                          <INPUT id="submit1" type="submit" value="  Copiar  " name="submit1" class="btn btn-success btn-sm">
                                      </td>
                                      <td width="15%" align="right" style="padding: 20px">
                                          <input type="button" value="  Cancelar  " name="cancelar" class="btn btn-warning btn-sm" onClick="javascript:window.location.replace('orc_principal.asp')">
                                      </td>
                                  </tr>
                        		   </table> 
                            </td>  
                        </tr>
                    </table>
              </form>
        </div>
        
    </div>

</BODY>
</HTML>
