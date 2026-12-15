<%
'Response.AddHeader "cache-control", "private"
'Response.AddHeader "pragma", "no-cache"
'Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
'Response.Expires=0
'response.Buffer = False
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<%
Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000
%>

<!--#include file="include/ConverteValor.inc"-->

<html>
<head>
<title>Relatórios</title>

<style>
TD#1 {
font-family:Verdana, Arial, Helvetica, sans-serif;
color:#000000;
font-size=9px;
border-bottom: #000000 1px solid;
border-right: #000000 1px solid;
};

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
CodLicitacao = request("codLicitacao")
Sql = "Select * from SysorcLicitacao where id=" & CodLicitacao

set rs = Conn.Execute(sql)
CodOrcamento = rs("CodOrcamento")
NumLicitacao = rs("numero")
MesAnoProposta = rs("MesAnoProposta")
titLicitacao = rs("titulo")
rs.close
set rs = nothing
Sql = "Select * from SysOrcLicitante where id_licitacao=" & CodLicitacao &" order by razao_social"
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
LIMITE INEXEQUÍVEL</font></font></b>
</td>
<td width="15%" ALIGN="center" valign="top">
<b><font color="#000099"><font face="Arial, Helvetica, sans-serif" size="1">
<%= DATE() %></font></font></b>
</td>
</tr>

<!--
<tr><td colspan="3" align="center"><font color="#FF0000"><b>RELATÓRIO EM TESTE</b></font></td></tr>
-->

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
<table border="0" width="100%" align="center">
<tr>
<td>
<table border="0" width="100%" align="center" cellpadding="2" cellspacing="0">
<tr>
<td width="50%" ALIGN="LEFT" valign="top">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
CONTRATAÇÃO : <%= NumLicitacao %>
</td>
<td width="50%" ALIGN="LEFT" valign="top">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
MES/ANO APRESENTAÇÃO DAS PROPOSTAS : <%= MesAnoProposta %>
</font></font></b>
</td>
</tr>
<tr>
<td width="50%" ALIGN="LEFT" valign="top" colspan="2">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
OBRA : <%= TitLicitacao %></font></font></b>
</td>
</tr>
</table>
</td>
</tr>
</table>
<%
'#######################
'FIM TITULO
'INICIO CORPO
'#######################

Sql = "select ((select IsNull(SUM(round(f.coeficiente*p.precounitario,2)),0) as total from frenteservico f, precoservico p, orcamento o where (o.codlicitacao = "& CodLicitacao &") and (o.codorcamento = f.codorcamento) and (o.datai0 = p.anomes) and (f.codservico = p.codservico)) + (select IsNull(SUM(round(f.coeficiente*e.precounitario,2)),0) from frenteservico f, servicoespecial e, orcamento o where (o.codlicitacao = "& CodLicitacao &") and (o.codorcamento = e.codorcamento) and (e.codorcamento = f.codorcamento) and (f.codservico = e.codservicoespecial))) as totalsab"

'Sql = "(select SUM(round(f.coeficiente*p.precounitario,2)) as total from frenteservico f, precoservico p, orcamento o where (o.codlicitacao = "& CodLicitacao &") and (o.codorcamento = f.codorcamento) and (o.datai0 = p.anomes) and (f.codservico = p.codservico)) union (select SUM(round(f.coeficiente*e.precounitario,2)) from frenteservico f, servicoespecial e, orcamento o where (o.codlicitacao = "& CodLicitacao &") and (o.codorcamento = e.codorcamento) and (e.codorcamento = f.codorcamento) and (f.codservico = e.codservicoespecial))"

set rs1 = Conn.Execute(sql)

%>

<table>
<tr>
 <td><font face="Arial, Helvetica, sans-serif" size="1">PREÇO SABESP :</font></td><td><font face="Arial, Helvetica, sans-serif" size="1"><%=formatcurrency(rs1("totalsab"))%> <b>( TOTAL A)</b></font></td>
</tr>
<tr>
  <td><font face="Arial, Helvetica, sans-serif" size="1">50% PREÇO SABESP :</font></td><td><font face="Arial, Helvetica, sans-serif" size="1"><%=formatcurrency(CDbl(rs1("totalsab"))/2)%></font></td>
</tr>
</table>
<br>

<%
sqlcodorc = "select codorcamento from orcamento where codlicitacao = " & CodLicitacao
set rscodorc = Conn.Execute(sqlcodorc)

Sql2 = "select sltt.razao_social, SUM(round(f.coeficiente*so.valor,2)) as total from sysorcorcamento so, frenteservico f, sysorclicitante sltt where (sltt.id_licitacao = so.id_licitacao) and (sltt.id = so.id_licitante) and (f.codfrente = so.codfrente) and (left(f.codservico,6) = so.codservico) and (sltt.id_licitacao = "& CodLicitacao &") and (f.codorcamento = "& rscodorc("codorcamento") &") group by sltt.razao_social order by total"

set rs2 = Conn.Execute(sql2)

%>
<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
<tr>
<td align="center" bgcolor="#cacaca" colspan="3"><font face="Arial, Helvetica, sans-serif" size="2">
 <b>RELAÇÃO DAS EMPRESAS COM VALOR OFERTADO ACIMA DE 50% E ABAIXO DO PREÇO SABESP</b>
</font></td>
</tr>

<%
numerador = 0
totalgeral = 0
Do While Not rs2.EOF
	if (CDbl(rs2("total")) > CDbl(rs1("totalsab"))/2) and (CDbl(rs2("total")) <= CDbl(rs1("totalsab"))) then
		numerador = numerador+1
		response.write "<tr><td align=right id=1 width='5%'>" & numerador & "</td><td id=1 width='75%'>" & rs2("razao_social") & "</td>"
		response.write "<td align=right id=1 width='20%'>" & formatcurrency(rs2("total")) & "</td>"
		response.write "</tr>"
		totalgeral = totalgeral + CDbl(rs2("total"))
	end if
rs2.MoveNext
Loop
%>

</tr>
</table>

<br>
<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
<tr>
<td align="center" bgcolor="#cacaca" colspan="3"><font face="Arial, Helvetica, sans-serif" size="2">
 <b>RELAÇÃO DAS EMPRESAS COM VALOR OFERTADO ABAIXO DE 50% DO PREÇO SABESP</b>
</font></td>
</tr>
<%
Vazio = True
rs2.MoveFirst
Do While Not rs2.EOF
	if CDbl(rs2("total")) <= CDbl(rs1("totalsab"))/2 then
		response.write "<tr><td align=right id=1 width='5%'>*</td><td id=1 width='75%'>" & rs2("razao_social") & "</td>"
		response.write "<td align=right id=1 width='20%'>" & formatcurrency(rs2("total")) & "</td>"
		response.write "</tr>"
		Vazio = False
	end if
rs2.MoveNext
Loop

%>
<%if Vazio then%>
<tr>
<td colspan="3" id=1>NÃO HÁ EMPRESAS</td>
</tr>
<%end if%>
</table>

<br>
<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
<tr>
<td align="center" bgcolor="#cacaca" colspan="3"><font face="Arial, Helvetica, sans-serif" size="2">
 <b>RELAÇÃO DAS EMPRESAS DESCLASSIFICADAS (VALOR OFERTADO ACIMA DO PREÇO SABESP)</b>
</font></td>
</tr>
<%
Vazio = True
rs2.MoveFirst
Do While Not rs2.EOF
	if CDbl(rs2("total")) > CDbl(rs1("totalsab")) then
		response.write "<tr><td align=right id=1 width='5%'>*</td><td id=1 width='75%'>" & rs2("razao_social") & "</td>"
		response.write "<td align=right id=1 width='20%'>" & formatcurrency(rs2("total")) & "</td>"
		response.write "</tr>"
		Vazio = False
	end if
rs2.MoveNext
Loop
%>

<%if Vazio then%>
<tr>
<td colspan="3" id=1>NÃO HÁ EMPRESAS</td>
</tr>
<%end if%>

</table>


<br>

<%
IF numerador > 0 THEN

      menorvalor = 0
      QualTotal = ""
      if (totalgeral/numerador) > CDbl(rs1("totalsab")) then
      	menorvalor = rs1("totalsab")
      	QualTotal = "A"
      else
      	menorvalor = (totalgeral/numerador)
      	QualTotal = "B"
      end if

%>

      <table border="1" align="center">
      <tr>
       <td align="center"><font face="Arial, Helvetica, sans-serif" size="1">
          MÉDIA ARITMÉTICA DAS PROPOSTAS CLASSIFICADAS<br>
          (Acima de 50% e abaixo do Preço Sabesp)<br>
          <%=formatcurrency(totalgeral/numerador)%> (Total B)<br><br>
          70% DO &quot;MENOR VALOR&quot; OBTIDO ENTRE TOTAL(A) E O TOTAL(B).<br>
          LIMITE INEXEQUÍVEL<br>
          <%=formatcurrency(CDbl(menorvalor)*.7)%> (Total <%=QualTotal%>)<br><br>
          80% DO &quot;MENOR VALOR&quot; OBTIDO ENTRE ITEM A E B<br>
          (limite caução adicional das empresas classificadas).<br>
          <%=formatcurrency(CDbl(menorvalor)*.8)%> (Total <%=QualTotal%>)<br><br>
          
       </font>
       </td>
      </tr>
      </table>
  
<%END IF%> 
    
  
<br>

<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
<tr>
<td align="center" bgcolor="#cacaca" colspan="3"><font face="Arial, Helvetica, sans-serif" size="2">
<b>CLASSIFICAÇÃO DO MENOR PREÇO</b></font></td>
</tr>

<%
rs2.MoveFirst
cont=0
Do While Not rs2.EOF
	'if (CDbl(rs2("total")) >= CDbl(rs1("totalsab"))/2) and (CDbl(rs2("total")) <= CDbl(rs1("totalsab"))) then
	if (CDbl(rs2("total")) <= CDbl(rs1("totalsab"))) then
		if CDbl(rs2("total")) >= (CDbl(menorvalor)*.7) then
		   cont=cont+1
		   response.write "<tr><td align=right id=1 width='5%'>" & cont & "</td><td id=1 width='75%'>" & rs2("razao_social") & "</td>"
		   response.write "<td align=right id=1 width='20%'>" & formatcurrency(rs2("total")) & "</td>"
		   response.write "</tr>"
		end if
	end if
rs2.MoveNext
Loop


rs2.MoveFirst
Do While Not rs2.EOF
	if (CDbl(rs2("total")) <= CDbl(rs1("totalsab"))) then
		if CDbl(rs2("total")) < (Cdbl(menorvalor)*.7) then
		   response.write "<tr><td align=right id=1 width='5%'>*</td><td id=1 width='75%'>" & rs2("razao_social") & "</td>"
		   response.write "<td align=center id=1 width='20%'>INEXEQUÍVEL </td>"
		   response.write "</tr>"
		end if
	end if
	
rs2.MoveNext
Loop

%>
</tr>
</table>

<font face="Arial, Helvetica, sans-serif" size="1">
<a href="javascript:window.close()" ONMOUSEOVER="self.status='Fechar';return true;" ONMOUSEOUT="self.status='';return true;">Fechar</a></font>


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


