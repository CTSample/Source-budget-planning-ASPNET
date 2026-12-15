<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True

Session.LCID = 1046
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<%Server.ScriptTimeout=360%>
<!--#include file="include/ConverteValor.inc"-->

<html>
<head>
<title>Relatórios</title>

<script>
	function arred(num){
	var valor = (eval(num));
	var casas = 2;
	var novo;
	novo = (Math.round( valor * Math.pow( 10 , casas ) ) / Math.pow( 10 ,casas ));
	return novo;
	}
</script>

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
SISTEMA DE PREÇOS E ORCAMENTOS - SPO<br><br>
PLANILHA - SINTÉTICO GERAL POR EMPRESA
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
<table border="0" width="100%" align="center">
<tr>
<td>
<table border="0" width="100%" align="center" cellpadding="2" cellspacing="0">
<tr>
<td width="50%" ALIGN="LEFT" valign="top">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
Contratação : <%= NumLicitacao %></font></font></b>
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

<tr>
<td width="50%" ALIGN="LEFT" valign="top" colspan="2">
<b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
LICITANTE : <%= rs("razao_social") %></font></font></b>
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
%>
<br>
<%'sql = "select * from sysorcorcamento where id_licitante=" & codlicitante & " and id_licitacao=" & codlicitacao & " order by codfrente,codservico"%>
<%'set rs=conn.execute(sql)%>
<%'x=0%>
<%totgeral=0%>
<%'tot=0%>
<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
<tr><font face="Arial, Helvetica, sans-serif" size="1">
  <td bgcolor="#cacaca"><font face="Arial, Helvetica, sans-serif" size="1">
    <center>ITEM</center>
  </font></td>
  <td bgcolor="#cacaca"><font face="Arial, Helvetica, sans-serif" size="1">
    <center>ESPECIFICAÇÃO</center>
  </font></td>
  <td bgcolor="#cacaca"><font face="Arial, Helvetica, sans-serif" size="1">
    <center>PREÇO TOTAL (R$)</center>
  </font></td>
  
</tr>
<!--<%'do while not rs.eof%>
    <%' sql = "exec pesprecosorcamentorel " & codorcamento & ",'" & rs("codservico") & "'," & rs("codfrente") %>
    <%' set rs2=conn.execute(sql) %>
    <%' if rs2.eof then %>
            <tr>
             <td colspan="5">
               ERRO NOS DADOS DA CONTRATAÇÃO
             </td>
            </tr>
         <%' response.end %>
    <%' end if %>      
    <%' if x="0" then %>
            <%'nome = rs2("NomeFrente")%>
    <%' end if %>      
    <%' if x <> rs("codfrente") then%>
          <%' if x<>"0" then %>
             <tr>
              <td>
               <font face="Arial, Helvetica, sans-serif" size="1">0<%'=x%></font>
              </td>
              <td colspan="1">
               <font face="Arial, Helvetica, sans-serif" size="1"><%'=Nome%></font>
              </td>
              <td colspan="1" align="right">
               <font face="Arial, Helvetica, sans-serif" size="1"><%'=formatcurrency(tot)%></font>
              </td>
             </tr>
            <%'tot=0%>
            <%'nome = rs2("NomeFrente")%>
            
          <%' end if %>
          <%' x = rs("codfrente")%>
    <%' end if%>
    <%'tot=tot + FormatNumber((cdbl(rs2("coeficiente"))*cdbl(rs("valor"))),2)%>
    <%'totgeral=totgeral+FormatNumber((cdbl(rs2("coeficiente"))*cdbl(rs("valor"))),2)%>
    <%'rs.movenext%>
<%'loop%>
<%' if x<>"0" then %>
             <tr>
              <td>
               <font face="Arial, Helvetica, sans-serif" size="1">0<%'=x%></font>
              </td>
              <td colspan="1">
               <font face="Arial, Helvetica, sans-serif" size="1"><%'=Nome%></font>
              </td>
              <td colspan="1" align="right">
               <font face="Arial, Helvetica, sans-serif" size="1"><%'=formatcurrency(tot)%></font>
              </td>
             </tr>
            <%'tot=0%>
<%' end if %>-->

<!-------------------------------------------------------->
<% 'sql = "select f.codfrente, orcf.nomefrente, SUM(round(f.coeficiente*so.valor,2)) as total from sysorcorcamento so, frenteservico f, orcamentofrente orcf where (f.codfrente = so.codfrente) and (left(f.codservico,6) = so.codservico) and (f.codorcamento = orcf.codorcamento) and (f.codfrente = orcf.codfrente) and (so.id_licitacao = "& codlicitacao &") and (so.id_licitante = "& codlicitante &") and (f.codorcamento = "& codorcamento &") group by f.codfrente, orcf.nomefrente order by f.codfrente"

sql = "select f.codfrente, orcf.nomefrente, SUM(round(f.coeficiente*so.valor,2)) as total" 
sql = sql & " from sysorcorcamento so"
sql = sql & " inner join frenteservico f ON f.codfrente = so.codfrente and f.codservicoNOVO = so.codservicoNOVO"
sql = sql & " inner join orcamentofrente orcf ON f.codorcamento = orcf.codorcamento and f.codfrente = orcf.codfrente"
sql = sql & " where (so.id_licitacao = "& codlicitacao &") and (so.id_licitante = "& codlicitante &") and" 
sql = sql & " (f.codorcamento = "& codorcamento &")" 
sql = sql & " group by f.codfrente, orcf.nomefrente" 
sql = sql & " order by f.codfrente"

set rs=conn.execute(sql) 

do while not rs.eof%>
	<tr>
		<td align="center">
			<font face="Arial, Helvetica, sans-serif" size="1"><%=String(8-Len(rs("codfrente")),"0")&rs("codfrente")%><%'=--ITEM COM 12 CASAS--String(12-Len(rs("codfrente")),"0")&rs("codfrente")%></font>
		</td>
		<td colspan="1">
			<font face="Arial, Helvetica, sans-serif" size="1"><%=rs("nomefrente")%></font>
		</td>
		<td colspan="1" align="right">
			<font face="Arial, Helvetica, sans-serif" size="1"><%=formatnumber(rs("total"))%></font>
		</td>
	</tr>
	<%totgeral = totgeral + CDbl(rs("total"))%>
<%rs.movenext%>
<%loop%>

<!-------------------------------------------------------->


</table><br><br>

<table border="1" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
    <tr><font face="Arial, Helvetica, sans-serif" size="1">
      <td align="right">
        <font face="Arial, Helvetica, sans-serif" size="1" color="blue">TOTAL GERAL (R$) : <%=formatnumber(totgeral)%></font>
      </td>
    </tr>
</table>
<br>
<a href="javascript:window.close()" ONMOUSEOVER="self.status='Fechar';return true;" ONMOUSEOUT="self.status='';return true;">Fechar</a>
<p>&nbsp;</p>
<%
Conn.close
set Conn = nothing
%>
</body>
</html>
