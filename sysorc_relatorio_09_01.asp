<%
'Response.AddHeader "cache-control", "private"
'Response.AddHeader "pragma", "no-cache"
'Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
'Response.Expires=0
'response.Buffer = False

session("LCID")=1046
%>


<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<!--#include file="include/ConverteValor.inc"-->

<%
Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000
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
Sql = "Select * from SysorcLicitacao where id=" & CodLicitacao
set rs = Conn.Execute(sql)
CodOrcamento = rs("CodOrcamento")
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




<table border="0" width="95%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
    <tr>
        <td>
            <table border="0" width="100%" align="center" cellpadding="1" cellspacing="0">
                <tr>
                    <td width="15%" ALIGN="left" valign="top">
                        <img src="Img/logo.png" width="48px" HEIGHT="63">
                    </td>
                    <td width="70%" ALIGN="center" valign="middle">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        SISTEMA DE PREÇOS E ORCAMENTOS - SPO<br><br>
                        ANÁLISE DE PROPOSTAS COMERCIAIS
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

<table border="0" width="95%" align="center" cellpadding="2" cellspacing="0">
    <tr>
        <td width="41%" ALIGN="LEFT" valign="top">
            <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
            Contratação : <%= NumLicitacao %><br>
            </font></font></b>
        </td>
        <td width="59%" ALIGN="LEFT" valign="top">
            <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
            MES/ANO APRESENTAÇÃO DAS PROPOSTAS : <%= MesAnoProposta %>
            </font></font></b>
        </td>
    </tr>
    <tr>
        <td width="100%" ALIGN="LEFT" valign="top" colspan="2">
            <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
            Obra : <%= TitLicitacao %></font></font></b>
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

<table border="0" width="95%" align="center" bordercolor="#000099" cellpadding="1" cellspacing="0">
    <tr>
        <td>
            <table border="1" width="100%" align="center" cellpadding="1" cellspacing="0" bordercolor="#000099">
                <tr height="30px">
                    <td width="5%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        ORDEM</font></font></b>
                    </td>
                    <td width="35%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        EMPRESA</font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        VALOR DA PROPOSTA (R$)</font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" colspan="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        DESVIO REF.<br> SABESP %</font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" colspan="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        DESCONTO REF.<br> SABESP %</font></font></b>
                    </td>
                </tr>
            </table>
    
            <%
            ordem = ""
            cor = "#ffffff"
            
            totgeralsab = 0
            %>
            
            <table border="0" bgcolor="<%= cor%>" width="100%" align="center" cellpadding="0" cellspacing="0" bordercolor="#000099">
                <tr height="30px">
                    <td width="5%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        &nbsp;</font></font></b>
                    </td>
                    <td width="35%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <b>SABESP</b></font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1"><b>
                        <%
                        'Sql = "select ((select IsNull(SUM(round(f.coeficiente*p.precounitario,2)),0) as total from frenteservico f, precoservico p, orcamento o where (o.codlicitacao = "& CodLicitacao &") and (o.codorcamento = f.codorcamento) and (o.datai0 = p.anomes) and (f.codservico = p.codservico)) + (select IsNull(SUM(round(f.coeficiente*e.precounitario,2)),0) from frenteservico f, servicoespecial e, orcamento o where (o.codlicitacao = "& CodLicitacao &") and (o.codorcamento = e.codorcamento) and (e.codorcamento = f.codorcamento) and (f.codservico = e.codservicoespecial))) as totalsab"
                        Sql = "select ("
                        Sql = Sql & " (select IsNull(SUM(round(f.coeficiente*p.precounitario,2)),0) as total" 
                        Sql = Sql & " from frenteservico f"
                        Sql = Sql & " inner join banco.dbo.precoservico p ON f.codservicoNOVO = p.codservico"
                        Sql = Sql & " inner join orcamento o ON o.codorcamento = f.codorcamento and o.datai0 = p.anomes"
                        Sql = Sql & " where o.codlicitacao = "& CodLicitacao &" )" 
                        Sql = Sql & " +" 
                        Sql = Sql & " (select IsNull(SUM(round(f.coeficiente*e.precounitario,2)),0)" 
                        Sql = Sql & " from frenteservico f"
                        Sql = Sql & " inner join PrecoServicoEspecial e ON e.codorcamento = f.codorcamento and f.codserviconovo = e.codservico"
                        Sql = Sql & " inner join orcamento o ON o.codorcamento = e.codorcamento"
                        Sql = Sql & " where o.codlicitacao = "& CodLicitacao &" )" 
                        Sql = Sql & " ) as totalsab"
                        
                        set rs1 = Conn.Execute(sql)
                        
                        totgeralsab = CDbl(rs1("totalsab"))
                        
                        response.write formatnumber(totgeralsab)
                        
                        %></b>
                        </font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        &nbsp;
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        &nbsp;
                    </td>
                </tr>
            </table>
            
            <%
            
            dim lici(100000)
            
            sqlcodorc = "select codorcamento from orcamento where codlicitacao = " & CodLicitacao
            set rscodorc = Conn.Execute(sqlcodorc)
            
            'Sql2 = "select sltt.razao_social, SUM(round(f.coeficiente*so.valor,2)) as total from sysorcorcamento so, frenteservico f, sysorclicitante sltt where (sltt.id_licitacao = so.id_licitacao) and (sltt.id = so.id_licitante) and (f.codfrente = so.codfrente) and (left(f.codservico,6) = so.codservico) and (sltt.id_licitacao = "& CodLicitacao &") and (f.codorcamento = "& rscodorc("codorcamento") &") group by sltt.razao_social order by total"
            Sql2 = "select sltt.razao_social, SUM(round(f.coeficiente*so.valor,2)) as total" 
            Sql2 = Sql2 & " from sysorcorcamento so"
            Sql2 = Sql2 & " inner join frenteservico f ON (f.codfrente = so.codfrente) and (f.codservicoNOVO = so.codservicoNOVO)"
            Sql2 = Sql2 & " inner join sysorclicitante sltt  ON (sltt.id_licitacao = so.id_licitacao) and (sltt.id = so.id_licitante)"
            Sql2 = Sql2 & " where (sltt.id_licitacao = "& CodLicitacao &") and" 
            Sql2 = Sql2 & " (f.codorcamento = "& codorcamento &")" 
            Sql2 = Sql2 & " group by sltt.razao_social" 
            Sql2 = Sql2 & " order by total"
                                  
            set rs = Conn.Execute(sql2)
            
            do while not rs.eof 
            
            if cor = "#ffffff" then
             cor = "#cfcfcf"
            else
             cor = "#ffffff"
            end if
            
            ordem = right(("000000" & cstr(i + 1)),3)
            %>
    
            <table border="0" bgcolor="<%= cor%>" width="100%" align="center" cellpadding="0" cellspacing="0" bordercolor="#000099">
                <tr height="30px">
                    <td width="5%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%= ordem %></font></font></b>
                    </td>
                    <td width="35%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%= rs("razao_social") %></font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%
                        lici(i) = CDbl(rs("total"))
                        
                        response.write formatnumber(rs("total"))
                        
                        'Soma de todas as licitantes
                        LicTot = LicTot + CDbl(rs("total"))
                        
                        'Soma de todas as licitantes ao quadrado
                        LicTotQuad = LicTotQuad + (CDbl(rs("total"))^2)
                        
                        %>
                        </font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%= FormatNumber(((CDbl(rs("total"))/totgeralsab)* 100),2) %> %</font></font></b>
                    </td>
                    <td width="20%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
                        <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                        <%= FormatNumber((((CDbl(rs("total"))/totgeralsab) - 1) * 100),2) %> %</font></font></b>
                    </td>
                </tr>
            </table>
            
            <%
             'i = total de licitantes
             i = i + 1
             rs.movenext
            loop
            %>
            
        </td>
    </tr>
</table>

<br>
<br>

<table border="1" width="50%" ALIGN="CENTER" cellpadding="1" cellspacing="0" bordercolor="#000099">
    <tr>
        <td width="100%" ALIGN="center">
             <table border="0" width="100%" align="center" cellpadding="1" cellspacing="0" bordercolor="#000099">
                 <tr height="30px">
                     <td WIDTH="60%" ALIGN="RIGHT">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         VALOR MÉDIO (R$) = &nbsp;
                         </font></font></b>
                     </td>
                     <td WIDTH="40%" ALIGN="LEFT">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         <%
                         vlMedio = (LicTot/i)
                        
                         response.write formatnumber(vlMedio)
                         'response.write("<br>" & LicTotQuad/i)
                         'response.write("<br>" & vlMedio^2)
                         %>
                         </font></font></b>
                     </td>
                 </tr>
                 <tr height="30px">
                     <td width="50%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         DESVIO PADRÃO (R$) = &nbsp;
                         </font></font></b>
                     </td>
                     <td width="50%" ALIGN="left" valign="MIDDLE" ROWSPAN="1">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         <%
                         desvp = Sqr((LicTotQuad/i)-(vlMedio^2))
                         
                         response.write formatnumber(desvp)
                          %>
                         </font></font></b>
                     </td>
                 </tr>
                 <tr height="30px">
                     <td width="50%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         (-) VALOR MÉDIO - DESVIO PADRÃO (R$) = &nbsp;
                         </font></font></b>
                     </td>
                     <td width="50%" ALIGN="left" valign="MIDDLE" ROWSPAN="1">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         <%
                         response.write formatnumber(vlMedio - desvp)
                         %>
                         </font></font></b>
                     </td>
                  </tr>
                  <tr height="30px">
                     <td width="50%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         (+) VALOR MÉDIO + DESVIO PADRÃO (R$) = &nbsp;
                         </font></font></b>
                     </td>
                     <td width="50%" ALIGN="left" valign="MIDDLE" ROWSPAN="1">
                         <b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                         <%
                         response.write formatnumber(vlMedio + desvp)
                         %>
                         </font></font></b>
                     </td>
                 </tr>
             </table>
        </td>
    </tr>
</table>


<br><br>


<table border="0" width="50%" align="CENTER" cellpadding="5" cellspacing="0" bordercolor="#000099">
    <tr>
        <td width="100%" ALIGN="center" valign="MIDDLE" ROWSPAN="1">
            <table border="1" width="100%" align="center" cellpadding="5" cellspacing="0" bordercolor="#000099">
                <tr>
                    <td width="25%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          TOTAL DE EMPRESAS<br>ACIMA DO DESVIO</font></font></b></center>
                    </td>
                    <td width="25%" ALIGN="left" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          TOTAL DE EMPRESAS<br>ABAIXO DO DESVIO</font></font></b></center>
                    </td>
                    <td width="25%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          TOTAL DE EMPRESAS<br>DENTRO DO DESVIO</font></font></b></center>
                    </td>
                    <td width="25%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          TOTAL DE EMPRESAS<br>CLASSIFICADAS</font></font></b></center>
                    </td>
                </tr>
                <tr>
                    <td width="25%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          <%
                          tot1 = 0
                          tot2 = 0
                          tot3 = 0
                          tot4 = i
                          
                           for x=0 to i-1
                            if Lici(x) >  (vlMedio + desvp) then
                             tot1 = tot1 + 1
                            elseif Lici(x) < (vlMedio - desvp) then
                             tot2 = tot2 + 1
                            else
                             tot3 = tot3 + 1
                            end if
                           next
                          
                          response.write tot1
                          %>
                          </font></font></b></center>
                    </td>
                    <td width="25%" ALIGN="left" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          <%= tot2%>
                          </font></font></b></center>
                    </td>
                    <td width="25%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          <%= tot3%>
                          </font></font></b></center>
                    </td>
                    <td width="25%" ALIGN="right" valign="MIDDLE" ROWSPAN="1">
                          <center><b><font color="#000000"><font face="Arial, Helvetica, sans-serif" size="1">
                          <%= tot4%>
                          </font></font></b></center>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
</table>


<br>
<font face="Arial," Helvetica, sans-serif size="1">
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
