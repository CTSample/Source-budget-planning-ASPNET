<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True
%>

<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<!--#include file="include/ConverteValor.inc"-->

<%Conn.CommandTimeout = 5000000%>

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
'CodOrcamento = rs("CodOrcamento")
NumLicitacao = rs("numero")
MesAnoProposta = rs("MesAnoProposta")
titLicitacao = rs("titulo")
rs.close
set rs = nothing
Sql = "Select razao_social from SysOrcLicitante where id=" & CodLicitante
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
SISTEMA DE PREÇOS E ORÇAMENTOS - SPO<br>
PLANILHA ORÇAMENTÁRIA<br>
GERAL POR EMPRESA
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
CONTRATAÇÃO : <%= NumLicitacao %>
</font></font></b>
</td>
<td width="50%" ALIGN="RIGHT" valign="top">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
MÊS/ANO APRESENTAÇÃO DAS PROPOSTAS : <%= MesAnoProposta %>
</font></font></b>
</td>
</tr>
<tr>
<td width="50%" ALIGN="LEFT" valign="top" colspan="2">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
OBRA : <%= TitLicitacao %>
</font></font></b>
</td>
</tr>
<tr>
<td width="50%" ALIGN="LEFT" valign="top" colspan="2">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
FORNECEDOR : <%= rs("razao_social")%></font></font></b>
</td>
</table>

<%
'#######################
'FIM TITULO
'INICIO CORPO
'#######################
%>
<br>
<%sql = "execute relatorio_planilhaHana "&codlicitacao&", "&codlicitante%>
<%set rs=conn.execute(sql)%>

<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
	<tr>
            <td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
              <center>ITEM</center>
            </font></td>
            <td bgcolor="#cacaca" width="40%"><font face="Arial, Helvetica, sans-serif" size="1">
              <center>ESPECIFICAÇÃO</center>
            </font></td>
			<td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
              <center>Nº PREÇO</center>
            </font></td>
            <td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
             <center>UNID.</center>
            </font></td>
			<td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
             <center>QUANT.</center>
            </font></td>
			<td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
             <center>PREÇO UNIT. R$</center>
            </font></td>
			<td bgcolor="#cacaca" width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
             <center>TOTAL R$</center>
            </font></td>
    </tr>
<%do while not rs.eof%>
	<%If rs("ord") > 1 then%>
		<tr bgcolor="#dadada">
			<td width="40%" colspan="5" align="right"><font face="Arial, Helvetica, sans-serif" size="1">
				 <b><%=rs("descricao")%></b>&nbsp;
				</font></td>
			<td width="10%" colspan="2" align="right"><font face="Arial, Helvetica, sans-serif" size="1">
				<b><%=FormatNumber(rs("total"))%></b>
			</font></td>
		</tr>
		<%response.Flush%>
	<%else%>
		<tr>
				<td width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
				  <center><%=rs("codfrente")%></center>
				</font></td>
				<td width="40%"><font face="Arial, Helvetica, sans-serif" size="1">
				 <%=rs("descricao")%>
				</font></td>
				<td width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
					<%If Trim(rs("codservico")) <> "" then%>
						<center><%=rs("codservico")%></center>
					<%else%>
						&nbsp;
					<%End if%>
				</font></td>
				<td width="10%"><font face="Arial, Helvetica, sans-serif" size="1">
					<%If Trim(rs("nome")) <> "" then%>
						<center><%=rs("nome")%></center>
					<%else%>
						&nbsp;
					<%End if%>
				</font></td>
				<td width="10%" align="right"><font face="Arial, Helvetica, sans-serif" size="1">
					<%If Trim(rs("coeficiente")) <> "" then%>
						<%=FormatNumber(rs("coeficiente"))%>
					<%else%>
						&nbsp;
					<%End if%>
				</font></td>
				<td width="10%" align="right"><font face="Arial, Helvetica, sans-serif" size="1">
					<%If Trim(rs("valor")) <> "" then%>
						<%=FormatNumber(rs("valor"))%>
					<%else%>
						&nbsp;
					<%End if%>
				</font></td>
				<td width="10%" align="right"><font face="Arial, Helvetica, sans-serif" size="1">
					<%If Trim(rs("total")) <> "" then%>
						<%=FormatNumber(rs("total"))%>
					<%else%>
						&nbsp;
					<%End if%>
				</font></td>
		</tr>
	<%End if%>
<%rs.movenext%>
<%loop%>

</table>


<br>
<a href="javascript:window.close()" ONMOUSEOVER="self.status='Fechar';return true;" ONMOUSEOUT="self.status='';return true;">Fechar</a>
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
