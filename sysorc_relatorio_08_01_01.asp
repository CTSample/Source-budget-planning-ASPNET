<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = False
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<!--#include file="include/ConverteValor.inc"-->

<%
Server.ScriptTimeout=305000000
conn.CommandTimeout=305000000
%>

<html>
<head>
<title>Relatórios</title>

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


</head>
<body bgcolor="#FFFFFF" text="#000000" link="#000099" vlink="#990000" alink="#FF0000">
<%
COdLicitacao = request("codLicitacao")
codlicitante= request("codLicitante")
Sql = "Select * from SysorcLicitacao where id=" & CodLicitacao
set rs = Conn.Execute(sql)
CodOrcamento = rs("CodOrcamento")
NumLicitacao = rs("numero")
MesAnoProposta = rs("MesAnoProposta")
titLicitacao = rs("titulo")
rs.close
set rs = nothing
Sql = "Select * from SysOrcLicitante where id=" & CodLicitante
set rs = Conn.Execute(sql)
'#######################
'INICIO HEADER
'#######################
%>



<%idLicita = CodLicitacao%>
<!--#include file="include/bloqueio_Licita.asp"-->




<div id="div1" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
    <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
      <tr>
        <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
        <td>&nbsp;<i>Aguarde...</i></td>
      </tr>
    </table>                            
</div>



<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
<tr>
<td>
<table border="0" width="100%" align="center" cellpadding="1" cellspacing="0">
<tr>
<td width="15%" ALIGN="center" valign="top">
<img src="Img/logo.png" WIDTH="53" HEIGHT="63">
</td>
<td width="70%" ALIGN="center" valign="middle">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
SISTEMA DE ORCAMENTO DE OBRAS<br>
DESVIO - ANALÍTICO GERAL POR EMPRESA/FRENTE<br>
(DETALHE POR FRENTE DE SERVIÇO DOS ITENS)
</font></font></b>
</td>
<td width="15%" ALIGN="center" valign="top">
<b><font color="#000099"><font face="Arial, Helvetica, sans-serif" size="1">
<%= DATE() %></font></font></b>
</td>
</tr>
</table>
</td>
</tr>
</table>
<%
'#######################
'FIM HEADER
'INICIO TITULO
'#######################
%>
<br>
<table border="0" width="100%" align="center" cellpadding="2" cellspacing="0">
<tr>
<td width="50%" ALIGN="LEFT" valign="top">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
CONTRATAÇÃO: <%= NumLicitacao %>
</font></font></b>
</td>
<td width="50%" ALIGN="RIGHT" valign="top">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
MÊS/ANO APRESENTAÇÃO DAS PROPOSTAS : <%= MesAnoProposta %>
</font></font></b>
</td>
</tr>
<tr>
<td width="100%" ALIGN="LEFT" valign="top" colspan="2">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
OBRA : <%= TitLicitacao %>
</font></font></b>
</td>
</tr>
<tr>
<td width="100%" ALIGN="LEFT" valign="top" colspan="2">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
FORNECEDOR : <%= rs("razao_social") %></font></font></b>
<%licitantenome=rs("razao_social")%>
</td>
</tr>
</table>
<%
'#######################
'FIM TITULO
'INICIO CORPO
'#######################
%>
<br>
<%'sql = "select * from sysorcorcamento where id_licitante=" & codlicitante & " and id_licitacao=" & codlicitacao & " order by codfrente,codservico"%>
<%'sql = "execute pesRelatorios "&codlicitante&", "&codlicitacao%>

<% sql = "exec relatDesvioAnaliticoPorEmpresaHana " & codlicitacao & "," & codlicitante %>
<%set rs=conn.execute(sql)%>
   <%'="relatDesvioAnaliticoPorEmpresaHana " & codlicitacao & "," & codlicitante%>
<%x=0%>
<%totgeral=0%>
<%totsab=0%>
<%totgeralsab=0%>
<%tot=0%>

<%do while not rs.eof%>
    <% 'sql = "exec pesprecosorcamentorel " & codorcamento & ",'" & rs("codservico") & "'," & rs("codfrente") %>
      <% 'set rs2=conn.execute(sql) %>
      <% 'if rs2.eof then %>
          <!--  <tr>
             <td colspan="6">
               ERRO NOS DADOS DA CONTRATAÇÃO
             </td>
            </tr>  
          ------------------------>
         <%'' response.end %>
      <% 'end if %>      
      <%'' if x <> rs("codfrente") then%>
      
      <% if right(rs("codfrente"),2) = "00" then %>
      
                  <% if x<>"0" then %>
                             <tr>
                              <td colspan="7" align="right">
                               <font face="Arial, Helvetica, sans-serif" size="1" color="blue">SUBTOTAL : </font>
                              </td>
                              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                                 <%=FormatNumber(totsab)%> 
                              </font></td>
                              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                                 <%=FormatNumber(tot)%> 
                              </font></td>
                              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                                  <%=round((tot/totsab)*100,2)%> 
                              </font></td>
                              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                                  <%=round(((tot/totsab) - 1 ) * 100,2)%> 
                              </font></td>
                             </tr>
                            </table><br><br>
                            <%tot=0%>
                            <%totsab=0%>
                  <% end if %>
                  
                    <table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
                     <tr>
                      <td align="center">
                       <font face="Arial, Helvetica, sans-serif" size="1" color="blue">0<%=rs("codfrente")%></font>
                      </td>
                      <td colspan="10">
                       <font face="Arial, Helvetica, sans-serif" size="1" color="blue"><%=rs("NomeFrente")%></font>
                      </td>
                     </tr>
                     <tr>
                          <td bgcolor="#cacaca" width="6%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>ITEM</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="23%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>ESPECIFICAÇÃO</center>
                          </font></td>
              			      <td bgcolor="#cacaca" width="6%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>Nº PREÇO</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="5%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>UN</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="8%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>QTDE</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="8%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>UNIT. SABESP R$</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="8%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>UNIT. LICIT. R$</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>TOTAL SABESP R$</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>TOTAL LICIT. R$</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="8%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>DESVIO%</center>
                          </font></td>
                          <td bgcolor="#cacaca" width="8%"><font face="Arial, Helvetica, sans-serif" size="1">
                            <center>DESCONTO%</center>
                          </font></td>
                     </tr>
                   <% x = rs("codfrente")%>
                   
      <% else %>
      
      
      <%totsab=totsab + (cdbl(rs("totsab")))%> 
      <%totgeralsab=totgeralsab + (cdbl(rs("totsab")))%> 
      <%tot=tot + FormatNumber((cdbl(rs("totlic"))),2)%> 
      <%totgeral=totgeral+FormatNumber((cdbl(rs("totlic"))),2)%> 
      
      <tr>
               <td align="center"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%'=mid(rs("codfrente"),1,1) & rs("codservico")%> 
                 
          		 <%
                 '*** ITEM COM 12 CASAS  *****
                 'if Len(rs("codfrente")) = 10 then 
          		 	 '	 Response.Write("00")
                 'elseif Len(rs("codfrente")) = 11 then
                 ''  Response.Write("0")
                 '****************************
                 
                 
                 if Len(rs("codfrente")) = 7 then 
                    Response.Write("0")
                 
                 
          				'NumCar = 5
          		   'else
          		   		'NumCar = 6 
          		   end if%>
                 
                 <%'=Left(rs("codfrente"),NumCar)%>
                 <%=rs("codfrente")%>
                 
          		 <%'if Len(rs("counter")) = 1 then Response.Write("0") end if%><%'=rs("counter")%>
             
               </font></td>
               
               <td><font face="Arial, Helvetica, sans-serif" size="1"> 
                    <%=rs("descr")%> 
                    
               </font></td>
               
        	     <td align="center"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=rs("codservico")%> 
               </font></td>
               
               <td align="center"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=rs("um")%> 
               </font></td>
               
               <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(rs("coeficiente"),2)%> 
               </font></td>
               
               <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(cdbl(rs("precosab")))%> 
               </font></td>
               
               <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(cdbl(rs("precolic")))%> 
               </font></td>
               
               <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(cdbl(rs("totsab")))%> 
               </font></td>
               
               <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(cdbl(rs("totlic")))%> 
               </font></td>
               
               <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=round((((cdbl(rs("totlic")))/(cdbl(rs("totsab"))))*100),2)%> 
               </font></td>
               
               <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=round(((((cdbl(rs("totlic")))/(cdbl(rs("totsab")))) - 1 ) * 100),2)%> 
               </font></td>
       
      </tr>
      
      <% end if %>
      
     <%rs.movenext%>
<%loop%>
<% if x<>"0" then %>
             <tr>
              <td colspan="7" align="right">
               <font face="Arial, Helvetica, sans-serif" size="1" color="blue">SUBTOTAL : </font>
              </td>
              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(totsab)%> 
              </font></td>
              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(tot)%> 
              </font></td>
              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                  <%=round((tot/totsab)*100,2)%> 
              </font></td>
              <td align="right"><font face="Arial, Helvetica, sans-serif" size="1"> 
                  <%=round(((tot/totsab) - 1 ) * 100,2)%>
              </font></td>
             </tr>
            </table><br><br>
            <%tot=0%>
<% end if %>

<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
             <tr>
              <td colspan="2" align="right" width="64%">
               <font face="Arial, Helvetica, sans-serif" size="1" color="blue">TOTAL GERAL : </font>
              </td>
              <td align="right" width="10%"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(totgeralsab)%> 
              </font></td>
              <td align="right" width="10%"><font face="Arial, Helvetica, sans-serif" size="1"> 
                 <%=FormatNumber(totgeral)%> 
              </font></td>
              <td align="right" width="8%"><font face="Arial, Helvetica, sans-serif" size="1"> 
                  <%=round((totgeral/totgeralsab)*100,2)%> 
              </font></td>
              <td align="right" width="8%"><font face="Arial, Helvetica, sans-serif" size="1"> 
                  <%=round(((totgeral/totgeralsab) - 1 ) * 100,2)%> 
              </font></td>
             </tr>
</table>

<br>
<font face="Arial, Helvetica, sans-serif" size="1">
<a href="javascript:window.close()" ONMOUSEOVER="self.status='Fechar';return true;" ONMOUSEOUT="self.status='';return true;">Fechar</a></font>
<p>&nbsp;</p>
<%
Conn.close
set Conn = nothing
%>

<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>


</body>
</html>
