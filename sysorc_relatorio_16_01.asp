<%
'Response.AddHeader "cache-control", "private"
'Response.AddHeader "pragma", "no-cache"
'Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
'Response.Expires=0
'response.Buffer = False

'Response.ContentType = "application/vnd.ms-excel"
'response.AddHeader "content-disposition", "inline; filename=arquivo.xls"
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<!--#include file="include/ConverteValor.inc"-->

<%
conn.CommandTimeout =500000000
Server.ScriptTimeout=500000000
%>

<html>
<head>
<title>Relatórios</title>

<style>
TD {
font-family:Verdana, Arial, Helvetica, sans-serif;
color:#000000;
font-size=10px;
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
COdLicitacao = request("codLicitacao")
Sql1 = "Select lic.numero,lic.MesAnoProposta,lic.titulo,lic.codorcamento,orc.datai0,lictt.razao_social,lictt.id from SysorcLicitacao lic, SysOrcLicitante lictt, Orcamento orc where (lic.id="& CodLicitacao &") and (lic.id=lictt.id_licitacao) and (lic.id=orc.codlicitacao)"
set rs1 = Conn.Execute(sql1)

NumLicitacao = rs1("numero")
MesAnoProposta = rs1("MesAnoProposta")
titLicitacao = rs1("titulo")

'rs.close
'set rs = nothing
'Sql = "Select * from SysOrcLicitante where id=" & CodLicitante
'set rs = Conn.Execute(sql)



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
        <td style="font-size=25px;">&nbsp;<i>Aguarde...</i></td>
      </tr>
    </table>                            
</div>



<table border="0" width="100%" align="center" cellpadding="1" cellspacing="0">
<tr>
<td>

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
PLANILHA GERAL SABESP X FORNECEDORES<br>
</font></font></b>
</td>
<td width="15%" ALIGN="center" valign="top">
<b><font color="#000099"><font face="Arial, Helvetica, sans-serif" size="1">
<%= DATE() %></font></font></b>
</td>
</tr>

<!-------------
<tr>
<td style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#ff0000" align="center" colspan="3">
	RELATÓRIO EM TESTES
</td>
</tr>
------>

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
</table>


<%
'#######################
'FIM TITULO
'INICIO CORPO
'#######################
%>
<br>

<%
Campos = ""
Selec = ""
Wher = ""
Nulo = ""
Licitantes=""
QLicit=0
            
do while not rs1.eof
	
	QLicit = QLicit + 1
	                         
	Campos = Campos + ",l"& QLicit &".bdi as bdil"& QLicit & ",l"& QLicit &".valor as punitl"& QLicit &", Round(l"& QLicit &".valor*p.coeficiente,2) as totall"& QLicit &", Round((l"& QLicit &".valor/p.precounitario)*100,2) as desviol"& QLicit &", Round(((l"& QLicit &".valor/p.precounitario) - 1 ) * 100,2) as descontol"& QLicit   

	Selec = Selec + ",(select codfrente, codservico, valor, bdi from sysorcorcamento where id_licitante = "& rs1("id") &") l" & QLicit

  if QLicit=1 then
     Wher = Wher + "(p.codfrente=l"& QLicit &".codfrente and p.codservicoantigo=l"& QLicit &".codservico)"
  else
     Wher = Wher + "and (p.codfrente=l"& QLicit &".codfrente and p.codservicoantigo=l"& QLicit &".codservico)"
  end if

	Nulo = Nulo + ",null,null,null,null,null"

	if QLicit = 1 then
		Licitantes = Licitantes + "'" + rs1("razao_social") + "'"
	else
		Licitantes = Licitantes +  "," + "'" + rs1("razao_social") + "'"
	end if

rs1.movenext
Loop

response.write "<script>licit = ["+ Licitantes +"];</script>"

%>


<%sql2 = "(select Right('0'+Cast(p.codfrente+p.counter as varchar(8)),8) as item, p.nome, p.codservico, p.unmed as unmed, p.coeficiente as quant, p.precounitario as sab, Round(p.precounitario*p.coeficiente,2) as totalsab "

sql2 = sql2 + Campos

rs1.movefirst

'sql2 = sql2 + " from (select fs.codfrente, s.codservicosiis as codservico, s.codservico as codservicoantigo, fs.coeficiente, fs.counter from frenteservico fs, servico s where s.codservico=fs.codservico and codorcamento="& rs1("codorcamento") &" UNION select fs.codfrente, (s.codservicoespecial), s.codservicoespecial, fs.coeficiente, fs.counter from frenteservico fs, servicoespecial s where s.codservicoespecial=fs.codservico and fs.codorcamento="& rs1("codorcamento") &" and fs.codorcamento=s.codorcamento) t1, (select nome, codservico, codunidademedida from (select descrsiis as nome, codservico, codunidademedida from servico UNION select nome, codservicoespecial, codunidademedida from servicoespecial where codorcamento="& rs1("codorcamento") &") as ns) t2, (select codunidademedida, nome from unidademedida) t3, (select codservico, precounitario from (select codservico, precounitario from precoservico where anomes="& rs1("datai0") &" UNION select codservicoespecial, precounitario from servicoespecial where codorcamento="& rs1("codorcamento") &") as plansabesp) t4 "

sql2 = sql2 + " from (select fs.codfrente, s.codservicosiis as codservico, s.codservico as codservicoantigo, fs.coeficiente, fs.counter," 
sql2 = sql2 + " s.descrsiis as nome, un.Nome as unmed, ps.PrecoUnitario"
sql2 = sql2 + " from frenteservico fs"
sql2 = sql2 + " INNER JOIN servico s ON fs.CodServico=s.CodServico"
sql2 = sql2 + " INNER JOIN unidademedida un ON s.CodUnidadeMedida=un.CodUnidadeMedida"
sql2 = sql2 + " INNER JOIN precoservico ps ON ps.CodServico=s.CodServico and ps.anomes="& rs1("datai0")
sql2 = sql2 + " where fs.codorcamento="& rs1("codorcamento")
sql2 = sql2 + " UNION"
sql2 = sql2 + " select fs.codfrente, (s.codservicoespecial), s.codservicoespecial, fs.coeficiente, fs.counter, s.Nome, un.Nome as unmed, s.PrecoUnitario"
sql2 = sql2 + " from frenteservico fs"
sql2 = sql2 + " INNER JOIN servicoespecial s ON fs.CodServico=s.CodServicoEspecial and s.CodOrcamento=fs.CodOrcamento"
sql2 = sql2 + " INNER JOIN unidademedida un ON s.CodUnidadeMedida=un.CodUnidadeMedida"
sql2 = sql2 + " where s.codorcamento="& rs1("codorcamento") &") p"

sql2 = sql2 + Selec

'sql2 = sql2 + " where ((t1.codservicoantigo = t2.codservico) or (t1.codservico = t2.codservico)) and (t2.codunidademedida=t3.codunidademedida) and ((t1.codservico = t4.codservico) or (t1.codservicoantigo = t4.codservico)) "

sql2 = sql2 + " where "

sql2 = sql2 + Wher

sql2 = sql2 + ") UNION (select Right('0'+Cast(codfrente as varchar(8)),8) as item, nomefrente,'&nbsp;','&nbsp;', null, null, null "

sql2 = sql2 + Nulo

sql2 = sql2 + " from orcamentofrente where codorcamento="& rs1("codorcamento") &") order by item"%>

<%set rs2=conn.execute(sql2)%>
                       
<table width="100%" border="1" bordercolor="#000099" align="center" cellpadding="1" cellspacing="0" style="table-layout: fixed;">
	<colgroup>
            <col width="100px">
            <col width="350px">
            <col width="100px">
            <col width="60px">
            <col width="90px">
            <col width="150px">
            <col width="150px">
            
            <script>
			   
				for (var i = 0 ; i <= licit.length-1 ; i++) 
  				{ 
  					document.write ("<col width='150px'>");
  					document.write ("<col width='100px'>");
  					document.write ("<col width='150px'>");
                    document.write ("<col width='110px'>");
                    document.write ("<col width='120px'>");
  				}

			</script>
            
    </colgroup>
    <tr>
           <td bgcolor="#cacaca" rowspan="2">
              <center>ITEM</center>
           </td>
            <td bgcolor="#cacaca" rowspan="2">
              <center>ESPECIFICAÇÃO</center>
            </td>
			<td bgcolor="#cacaca" rowspan="2">
              <center>Nº PREÇO</center>
            </td>
            <td bgcolor="#cacaca" rowspan="2">
             <center>UNID.</center>
            </td>
			<td bgcolor="#cacaca" rowspan="2">
             <center>QUANT.</center>
            </td>
			<td bgcolor="#cacaca" rowspan="2">
             <center>PREÇO UNIT. SABESP R$</center>
            </td>
			<td bgcolor="#cacaca" rowspan="2">
             <center>TOTAL SABESP R$</center>
            </td>

			<%'rs1.movefirst%>
			<%'do while not rs1.eof%>

			<script>
			   
				for (var i = 0 ; i <= licit.length-1 ; i++) 
				{ 
					document.write ("<td bgcolor='#cacaca' colspan='5' align='center'>");
					document.write (licit[i]);
					document.write ("</td>");
				}

			</script>
				
			<%'rs1.movenext
			'loop%>

		</tr>
		<tr>

			<%'rs1.movefirst%>
			<%'do while not rs1.eof%>

			<script>
			   
				for (var i = 0 ; i <= licit.length-1 ; i++)             
				{ 
					document.write ("<td bgcolor='#cacaca' align='center'>");
					document.write ("PREÇO UNIT. R$");
					document.write ("</td>");
                    document.write ("<td bgcolor='#cacaca' align='center'>");
					document.write ("BDI %");
					document.write ("</td>");
					document.write ("<td bgcolor='#cacaca' align='center'>");
					document.write ("TOTAL R$");
					document.write ("</td>");
					document.write ("<td bgcolor='#cacaca' align='center'>");
					document.write ("DESVIO %");
					document.write ("</td>");
					document.write ("<td bgcolor='#cacaca' align='center'>");
					document.write ("DESCONTO %");
					document.write ("</td>");
				}

			</script>
				
			<%'rs1.movenext
			'loop%>

    </tr>

	<%do while not rs2.eof%>
		<tr>
			<td align="center">
				<%=rs2("item")%>
			</td>
			<td align="left" width="50000" >
				<%=rs2("nome")%>
			</td>
			<td align="center">
				<%If Trim(rs2("codservico")) <> "" then%>
					<%=rs2("codservico")%>
				<%else%>
					&nbsp;
				<%End if%>
			</td>

			<%If Right(rs2("item"),2) = "00" then%>
				<td>
					&nbsp;
				</td>
				<td>
					&nbsp;
				</td>
				<td>
					&nbsp;
				</td>
				<td>
					&nbsp;
				</td>
			<%else%>
				<td align="center">
					<%=rs2("unmed")%>
				</td>
				<td align="right">
					<%=FormatNumber(rs2("quant"))%>
					<%'=rs2("quant")%>
				</td>
				<td align="right">
					<%=FormatNumber(rs2("sab"))%>
					<%'=rs2("sab")%>
				</td>
				<td align="right">
					<%=FormatNumber(rs2("totalsab"))%>
					<%'=rs2("totalsab")%>
				</td>
			<%End if%>

			<%For i = 1 To QLicit%>
				<%If Right(rs2("item"),2) = "00" then%>
					<td>
						&nbsp;
					</td>
					<td>
						&nbsp;
					</td>
                    <td>
						&nbsp;
					</td>
					<td>
						&nbsp;
					</td>
					<td>
						&nbsp;
					</td>
				<%else%>
					<td align="right">
						<%=FormatNumber(rs2("punitl" & i))%>
						<%'=rs2("punitl" & i)%>
					</td>
                    <td align="right">
						<%=FormatNumber(rs2("bdil" & i))%>
					</td>
					<td align="right">
						<%=FormatNumber(rs2("totall" & i))%>
						<%'=rs2("totall" & i)%>
					</td>
					<td align="right">
						<%=FormatNumber(rs2("desviol" & i))%> 
						<%'=rs2("desviol" & i)%>
					</td>
					<td align="right">
						<%=FormatNumber(rs2("descontol" & i))%>
						<%'=rs2("desviol" & i)%>
					</td>
				<%End if%>
  			<%Next%>
		</tr>
	<%rs2.movenext
	loop%>

</table>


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

<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>


</body>
</html>
