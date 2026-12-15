<%
'Response.AddHeader "cache-control", "private"
'Response.AddHeader "pragma", "no-cache"
'Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
'Response.Expires=0
'response.Buffer = False
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<%Server.ScriptTimeout=950000000%>
<%conn.CommandTimeout =950000000%>
<!--#include file="include/ConverteValor.inc"-->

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
COdLicitante = request("codLicitante")

Sql = "Select * from SysorcLicitante where id=" & CodLicitante
set rs = Conn.Execute(sql)
nomelicitante = rs("razao_social")
rs.close
set rs = nothing

Sql = "Select * from SysorcLicitacao where id=" & CodLicitacao
set rs = Conn.Execute(sql)
CodOrcamento = rs("CodOrcamento")
i0Lic = RIGHT(rs("MesAnoLicitacao"),4) & LEFT(rs("MesAnoLicitacao"),2) 
NumLicitacao = rs("numero")
MesAnoProposta = rs("MesAnoProposta")
titLicitacao = rs("titulo")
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
SISTEMA DE ORCAMENTO DE OBRAS<br>
DESVIO - SINTÉTICO GERAL POR EMPRESA<br>
(RESUMO GERAL POR FRENTE DE SERVIÇO)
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
            Contratação : <%= NumLicitacao %>
        </td>
        <td width="50%" ALIGN="LEFT" valign="top">
            <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
            MES/ANO APRESENTAÇÃO DAS PROPOSTAS : <%= MesAnoProposta %>
            </font></font></b>
        </td>
    </tr>
        
    <tr>
        <td width="100%" ALIGN="LEFT" valign="top" colspan="2">
            <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
            Obra : <%= TitLicitacao %>
        </td>
    </tr>
    
    <tr>
        <td width="100%" ALIGN="LEFT" valign="top" colspan="2">
            <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
            Fornecedor : <%= nomelicitante %></font></font></b>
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

<table border="0" width="100%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
    <tr>
        <td>
            <table border="1" width="100%" align="center" cellpadding="1" cellspacing="0" bordercolor="#000099">
                <tr>
                    <td width="10%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        ITEM</font></font></b>
                    </td>
                    <td width="40%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        ESPECIFICAÇÃO</font></font></b>
                    </td>
                    <td width="15%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        TOTAL SABESP</font></font></b>
                    </td>
                    <td width="15%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        TOTAL <%= NOMELICITANTE %></font></font></b>
                    </td>
                    <td width="10%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        DESVIO % </font></font></b>
                    </td>
                    <td width="10%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        DESCONTO % </font></font></b>
                    </td>
                </tr>
            </table>
            
            <table border="0" width="100%" align="center" cellpadding="1" cellspacing="0" bordercolor="#000099">
        
            <%
            
            Sql = "exec relatDesvioSintetPorEmpresaHana " & COdLicitacao & "," & COdLicitante & "," & CodOrcamento & "," & i0Lic
        
            set rs = Conn.Execute(sql)
            i = 1
            ordem = ""
            cor = "#bebebe"
            Tot = 0
            Tot1 = 0
            do while not rs.eof 
                     if cor = "#ffffff" then
                      cor = "#bebebe"
                     else
                      cor = "#ffffff"
                     end if
                    %>
                    
                        <tr bgcolor="<%= cor%>">
                            <td width="10%" ALIGN="center" valign="MIDDLE">
                                <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                                <%
                                if len(rs("codfrente")) = 7 then
                                   Response.Write("0")
                                end if
                                
                                Response.Write(rs("codfrente"))
                                %></font></font></b>
                            </td>
                            <td width="40%" ALIGN="left" valign="MIDDLE">
                                <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                                <%
                                 codfrente = 0
                                 nomefrente = "&nbsp;"
                                         Tot = Tot + CDbl(rs("Totallic"))               
                                         Tot1 = Tot1 + CDbl(rs("Totalsab"))
                                        %>
                                
                                <%= rs("nomefrente") %>
                                </font></font></b>
                            </td>
                            <td width="15%" ALIGN="center" valign="MIDDLE">
                                <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                                <%= FormatCurrency(rs("Totalsab")) %></font></font></b>
                            </td>
                            <td width="15%" ALIGN="center" valign="MIDDLE">
                                <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                                <%= formatcurrency(rs("Totallic")) %></font></font></b>
                            </td>
                            <td width="10%" ALIGN="center" valign="MIDDLE">
                                <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                                <%if CDbl(rs("Totalsab")) > 0 then%>
                                	<%= round(((CDbl(rs("Totallic"))/CDbl(rs("Totalsab")))*100),2) %></font></font></b>
                                <%else%>
                                	ERRO
                                <%end if%>
                            </td>
                            <td width="10%" ALIGN="center" valign="MIDDLE">
                                <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                                <%if CDbl(rs("Totalsab")) > 0 then%>
                                	<%= round((((CDbl(rs("Totallic"))/CDbl(rs("Totalsab"))) - 1) * 100),2) %></font></font></b>
                                <%else%>
                                	ERRO
                                <%end if%>
                            </td>
                        </tr>
                    
                    
            <%
             i = i + 1
             rs.movenext
            loop
            %>
            
            </table>
            
            <table border="1" width="100%" align="center" cellpadding="1" cellspacing="0" bordercolor="#000099">
                <tr>
                    <td width="60%" ALIGN="RIGHT" valign="MIDDLE" colspan="2">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        TOTAL GERAL -- &gt;</font></font></b>
                    </td>
                        <td width="15%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%= formatcurrency(tot1)%></font></font></b>
                    </td>
                    <td width="15%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%= formatcurrency(tot)%></font></font></b>
                    </td>
                    <td width="10%" ALIGN="center" valign="MIDDLE">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%= round(((Tot/Tot1)*100),2) %></font></font></b>
                    </td>
                </tr>
            </table>
            
        </td>
    </tr>
</table>


<p>
<br>
<a href="javascript:window.close()" ONMOUSEOVER="self.status='Voltar';return true;" ONMOUSEOUT="self.status='';return true;">Fechar</a>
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

