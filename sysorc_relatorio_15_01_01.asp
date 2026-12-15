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
Server.ScriptTimeout=15000
conn.CommandTimeout=50000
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
CodLicitacao = request("codLicitacao")
Codlicitante= request("codLicitante")
'Classif= request("classif")
Classif= "desvio"

Sql = "Select * from SysorcLicitacao where id=" & CodLicitacao
set rs = Conn.Execute(sql)
NumLicitacao = rs("numero")
MesAnoProposta = rs("MesAnoProposta")
titLicitacao = rs("titulo")
rs.close
set rs = nothing
Sql = "Select razao_social from SysOrcLicitante where id=" & CodLicitante
set rs = Conn.Execute(sql)
RazaoSocial = rs("razao_social")
rs.close
set rs = nothing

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
DESVIO DE PREÇOS SABESP X FORNECEDOR<br>

<%If classif = "desvio" then%>
	(DETALHE POR NÚMERO DE PREÇO - CLASSIFICAÇÃO POR DESVIO)
<%else%>
	(DETALHE POR NÚMERO DE PREÇO - CLASSIFICAÇÃO POR NÚMERO DE PREÇO)
<%End IF%>

</font></font></b>
</td>
<td width="15%" ALIGN="center" valign="top">
<b><font color="#000099"><font face="Arial, Helvetica, sans-serif" size="1">
<%= Day(DATE())&"/"&Month(DATE())&"/"&Year(DATE()) %></font></font></b>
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
OBJETO : <%= TitLicitacao %>
</font></font></b>
</td>
</tr>
<tr>
<td width="50%" ALIGN="LEFT" valign="top" colspan="2">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
FORNECEDOR : <%= RazaoSocial%></font></font></b>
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

<%Sql = "select SUM(fs.coeficiente*sys.valor) as total from sysorcorcamento sys, frenteservico fs where (left(fs.codservico,6)=sys.codservico) and (fs.codfrente=sys.codfrente) and (fs.codorcamento=(select codorcamento from orcamento where codlicitacao="& CodLicitacao &")) and (sys.id_licitacao="& CodLicitacao &") and (sys.id_licitante="& CodLicitante &")"
set rs = Conn.Execute(sql)%>

<%TotalLicitante = rs("Total")%>

<%Set rs = Nothing%>

<%Sql="SELECT ( (select ISNULL(SUM(ps.precounitario*fs.coeficiente),0) as total from frenteservico fs, banco.dbo.precoservico ps, orcamento orc where (orc.codlicitacao="& CodLicitacao &") and (orc.codorcamento=fs.codorcamento) and (fs.codservicoNovo=ps.codservico) and (ps.anomes=orc.datai0))   +    (select ISNULL(SUM(serv.precounitario*fs.coeficiente),0) as total from frenteservico fs, precoservicoespecial serv, orcamento orc where (orc.codlicitacao="& CodLicitacao &") and (orc.codorcamento=fs.codorcamento) and (orc.codorcamento=serv.codorcamento) and (fs.codservicoNovo=serv.codservico))) as Total"%>
<%set rs = Conn.Execute(sql)%>

<%TotalSabesp = rs("Total")%>

<%Set rs = Nothing%>
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
<%'Sql="(select serv.codservicosiis as codservico, serv.descrsiis Nome, um.Nome as 'Unid', ps.precounitario, sysorc.valor, ((sysorc.valor/ps.precounitario)*100) as Desvio, (((sysorc.valor/ps.precounitario)-1)*100) as Desconto, SUM(ps.precounitario*fs.coeficiente) as PartSabesp, SUM(sysorc.valor*fs.coeficiente) as PartLicit from frenteservico fs, servico serv, precoservico ps, unidademedida um, orcamento orc, sysorcorcamento sysorc where (orc.codlicitacao="& CodLicitacao &") and (orc.codorcamento=fs.codorcamento) and (fs.codservico=serv.codservico) and (serv.codservico=ps.codservico) and (ps.anomes=orc.datai0) and (serv.codunidademedida=um.codunidademedida) and (left(fs.codservico,6)=sysorc.codservico) and (fs.codfrente=sysorc.codfrente) and (sysorc.id_licitante="& CodLicitante &") and (orc.codlicitacao=sysorc.id_licitacao) group by  serv.codservicosiis, serv.descrsiis, um.Nome, ps.precounitario, sysorc.valor, ((sysorc.valor/ps.precounitario)*100)) UNION (select serv.codservicoespecial, serv.Nome, um.Nome as 'Unid', serv.precounitario, sysorc.valor, ((sysorc.valor/serv.precounitario)*100) as Desvio, (((sysorc.valor/serv.precounitario)-1)*100) as Desconto,  SUM(serv.precounitario*fs.coeficiente) as PartSabesp, SUM(sysorc.valor*fs.coeficiente) as PartLicit from frenteservico fs, servicoespecial serv, unidademedida um, orcamento orc, sysorcorcamento sysorc where (orc.codlicitacao="& CodLicitacao &") and (orc.codorcamento=fs.codorcamento) and (orc.codorcamento=serv.codorcamento) and (fs.codservico=serv.codservicoespecial) and (serv.codunidademedida=um.codunidademedida) and (fs.codservico=sysorc.codservico) and (fs.codfrente=sysorc.codfrente) and (sysorc.id_licitante="& CodLicitante &") and (orc.codlicitacao=sysorc.id_licitacao) group by serv.codservicoespecial, serv.Nome, um.Nome, serv.precounitario, sysorc.valor, ((sysorc.valor/serv.precounitario)*100)) order by " & Classif%>

<%
SQL="("
SQL=SQL & " select CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.descrsiis as Nome, um.Nome as 'Unid', ps.precounitario, sysorc.valor," 
SQL=SQL & " ((sysorc.valor/ps.precounitario)*100) as Desvio, (((sysorc.valor/ps.precounitario)-1)*100) as Desconto," 
SQL=SQL & " SUM(ps.precounitario*fs.coeficiente) as PartSabesp, SUM(sysorc.valor*fs.coeficiente) as PartLicit" 
SQL=SQL & " from frenteservico fs"
SQL=SQL & " inner join banco.dbo.servicos s ON fs.CodServicoNovo=s.codservico"
SQL=SQL & " inner join banco.dbo.precoservico ps ON s.codservico=ps.codservico"
SQL=SQL & " inner join banco.dbo.unidademedida um ON s.codunidademedida=um.codunidademedida"
SQL=SQL & " inner join orcamento orc ON orc.codorcamento=fs.codorcamento and ps.anomes=orc.datai0"
SQL=SQL & " inner join sysorcorcamento sysorc ON fs.CodServicoNovo=sysorc.CodServicoNovo and fs.codfrente=sysorc.codfrente and orc.codlicitacao=sysorc.id_licitacao"
SQL=SQL & " where s.Status=2 and s.Tipo_BE='1' and orc.codlicitacao="& CodLicitacao &" and sysorc.id_licitante="& CodLicitante
SQL=SQL & " group by  s.codservico, s.Tipo_BE, s.descrsiis, um.Nome, ps.precounitario, sysorc.valor,((sysorc.valor/ps.precounitario)*100)"
SQL=SQL & " )" 
SQL=SQL & " UNION ("
SQL=SQL & " select CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.descrsiis as Nome, um.Nome as 'Unid', p.precounitario, sysorc.valor," 
SQL=SQL & " ((sysorc.valor/p.precounitario)*100) as Desvio, (((sysorc.valor/p.precounitario)-1)*100) as Desconto,"  
SQL=SQL & " SUM(p.precounitario*fs.coeficiente) as PartSabesp, SUM(sysorc.valor*fs.coeficiente) as PartLicit" 
SQL=SQL & " from frenteservico fs"
SQL=SQL & " inner join banco.dbo.servicos s ON fs.CodServicoNovo=s.codservico"
SQL=SQL & " inner join PrecoServicoEspecial p ON fs.CodServicoNovo=p.codservico"
SQL=SQL & " inner join banco.dbo.unidademedida um ON s.codunidademedida=um.codunidademedida"
SQL=SQL & " inner join orcamento orc ON orc.codorcamento=fs.codorcamento and orc.codorcamento=p.codorcamento"
SQL=SQL & " inner join sysorcorcamento sysorc ON fs.CodServicoNovo=sysorc.CodServicoNovo and fs.codfrente=sysorc.codfrente and orc.codlicitacao=sysorc.id_licitacao"
SQL=SQL & " where orc.codlicitacao="& CodLicitacao &" and sysorc.id_licitante="& CodLicitante
SQL=SQL & " group by s.codservico, s.Tipo_BE, s.descrsiis, um.Nome, p.precounitario, sysorc.valor, ((sysorc.valor/p.precounitario)*100)"
SQL=SQL & " )" 
SQL=SQL & " order by Desvio"
%>

<%set rs = Conn.Execute(sql)%>
<%'=sql%>
<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
	<tr style="font-size:9px;font-family:Verdana, Arial, Helvetica, sans-serif">
		<td width="5%" rowspan="2" align="center">
			Nº DO PREÇO
		</td>
		<td width="40%" rowspan="2">
			ESPECIFICAÇÃO
		</td>
		<td width="5%" rowspan="2" align="center">
			UNID.
		</td>
		<td width="16%" colspan="2" align="center">
			PARTICIPAÇÃO %
		</td>
		<td width="20%" colspan="2" align="center">
			PREÇO UNITÁRIO R$
		</td>
		<td width="7%" rowspan="2" align="center">
			DESVIO %
		</td>
		<td width="7%" rowspan="2" align="center">
			DESCONTO %
		</td>
	</tr>
	<tr style="font-size:9px;font-family:Verdana, Arial, Helvetica, sans-serif">
		<td width="8%" align="center">
			SABESP
		</td>
		<td width="8%" align="center">
			FORNECEDOR
		</td>
		<td width="10%" align="center">
			SABESP
		</td>
		<td width="10%" align="center">
			FORNECEDOR
		</td>
	</tr>

	<%do while not rs.eof%>
		<tr style="font-size:9px;font-family:Verdana, Arial, Helvetica, sans-serif">
			<td align="center">
				<%=rs("codservico")%>
			</td>
			<td>
				<%=rs("nome")%>
			</td>
			<td align="center">
				<%=rs("unid")%>
			</td>
			<td align="right">
				<%=FormatNumber((CDbl(rs("PartSabesp"))/CDbl(TotalSabesp))*100,4)%>
				<%'=CDbl(rs("PartSabesp"))&" - "&CDbl(TotalSabesp)%>
			</td>
			<td align="right">
				<%'=FormatNumber(rs("PartLicit"))%>
				<%=FormatNumber((CDbl(rs("PartLicit"))/CDbl(TotalLicitante))*100,4)%>
			</td>
			<td align="right">
				<%=FormatNumber(rs("precounitario"))%>
			</td>
			<td align="right">
				<%=FormatNumber(rs("valor"))%>
			</td>
			<td align="right">&nbsp;
				<%=FormatNumber(rs("Desvio"),4)%>
			</td>
			<td align="right">&nbsp;
				<%=FormatNumber(Abs(FormatNumber(rs("Desconto"),4)),4)%>
			</td>
		</tr>

	<%rs.movenext%>
	<%loop%>

</table>

<%
Set rs = Nothing
Conn.close
set Conn = nothing
%>

<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>


</body>
</html>
