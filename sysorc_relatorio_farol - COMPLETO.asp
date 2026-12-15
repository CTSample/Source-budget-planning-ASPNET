<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<!--#include file="include/ConverteValor.inc"-->

<%
conn.CommandTimeout =500000000
Server.ScriptTimeout=500000000

Response.CharSet = "ISO-8859-1"
Response.CodePage = 28591
Session.LCID = 1046
%>

<html>
<head>
<title>Farol</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>

<style>

#tabFarol > thead {
  	z-index: 3;
  	background-color: #396da0;
    position: sticky;
    top: 0;
}

#tabFarol > thead > tr > th.tcColFix{
  	z-index: 4;
    background-color: #396da0;
}

#tabFarol > thead > tr > th {
    color: #fff;
}

#tabFarol > tbody > tr {
  	background-color: #fff;
}

#tabFarol{
    /*Resolve o problema das bordas que "sobem"*/
    position: relative;
    border-collapse: separate;
    border-spacing: 0;
    
    th, td {
    position: sticky;
    border-width: 0.5px;
    border-color: #000;
    font-family: Verdana;
    vertical-align: middle;   
    }
}  

.row {
    padding-bottom: 10px;
}

</style>

</head>


<body>

<%
COdLicitacao = request("codLicitacao")
Sql1 = "Select lic.numero,lic.MesAnoProposta,lic.titulo,lic.codorcamento,orc.datai0,lictt.razao_social,lictt.id from SysorcLicitacao lic, SysOrcLicitante lictt, Orcamento orc where (lic.id="& CodLicitacao &") and (lic.id=lictt.id_licitacao) and (lic.id=orc.codlicitacao)"
set rs1 = Conn.Execute(sql1)

NumLicitacao = rs1("numero")
MesAnoProposta = rs1("MesAnoProposta")
titLicitacao = rs1("titulo")
%>


<%idLicita = CodLicitacao%>
<!--#include file="include/bloqueio_Licita.asp"-->



<!------------------------------------------------------------------------------------------------------->


<div class="fixed-top">

    <div style="padding: 5px;padding-left: 35px;height: 60px;background-color:#fab180;-webkit-border-bottom-right-radius:20px;-webkit-border-top-right-radius:20px;">
          <table border="0" width="98%">
              <tr style="">                            
                  <td width="55%" style="text-align: left;font-size: 22px; font-family: Verdana;color: #613107;font-weight: 600;">
                      <i>Reequilíbrios</i> 
                  </td>
                  <td width="15%" align="right">
                     <div>
                         <button type="button" style="display: none;" class="btn btn-light" id="tirarfiltro">
                           Retirar filtros
                         </button> 
                     </div>                                                                               
                  </td>                                                              
                  <td width="15%" align="center">
                     <button type="button" class="btn btn-light" id="limpar" onclick='document.getElementById("edID").value = -1;document.getElementById("titEdicao").innerHTML = "Inclusão";$("#modalEdicao").modal("show");'>
                       Novo
                     </button>     
                  </td>
                  <td width="15%" align="right">
                     <span class="badge badge-dark bg-light"><a href="index.asp"></a></span>   
                  </td>
              </tr>
          </table>
    </div>
    
</div>

<!------------------------------------------------------------------------------------------------------->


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
	
	Campos = Campos + ",l"& QLicit &".valor as punitl"& QLicit &", Round(l"& QLicit &".valor*p.coeficiente,2) as totall"& QLicit &", Round((l"& QLicit &".valor/p.precounitario)*100,2) as desviol"& QLicit &", Round(((l"& QLicit &".valor/p.precounitario) - 1 ) * 100,2) as descontol"& QLicit

	Selec = Selec + ",(select codfrente, codservico, valor from sysorcorcamento where id_licitante = "& rs1("id") &") l" & QLicit

  if QLicit=1 then
     Wher = Wher + "(p.codfrente=l"& QLicit &".codfrente and p.codservicoantigo=l"& QLicit &".codservico)"
  else
     Wher = Wher + "and (p.codfrente=l"& QLicit &".codfrente and p.codservicoantigo=l"& QLicit &".codservico)"
  end if

	Nulo = Nulo + ",null,null,null,null"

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


<!------------------------------------------------------------------------------------>


<div style="width: 100%;padding-left: 10px;padding-right: 10px;height: calc(100% - 90px);margin-top: 50px;">
  <div style="width: 100%;height: 100%;overflow: auto;">
    <TABLE border="0" id="tabFarol" align="center" class="table" width="100%" style="table-layout: fixed;">
        <thead>
        	<tr>
               <th WIDTH="95px" class="tcColFix" rowspan="2">
                  <center>ITEM</center>
               </th>
                <th bgcolor="#cacaca" width="25%" rowspan="2">
                  <center>ESPECIFICAÇÃO</center>
                </th>
    			<th bgcolor="#cacaca" rowspan="2" width="8%">
                  <center>Nº PREÇO</center>
                </th>
                <th bgcolor="#cacaca" rowspan="2">
                 <center>UNID.</center>
                </th>
    			<th bgcolor="#cacaca" rowspan="2" width="6%">
                 <center>QUANT.</center>
                </th>
    			<th bgcolor="#cacaca" rowspan="2" width="6%">
                 <center>PREÇO UNIT. SABESP R$</center>
                </th>
    			<th bgcolor="#cacaca" rowspan="2" width="6%">
                 <center>TOTAL SABESP R$</center>
                </th>
        
       
        			<script>
        			   
        				for (var i = 0 ; i <= licit.length-1 ; i++) 
        				{ 
        					document.write ("<th bgcolor='#cacaca' colspan='4' align='center'>");
        					document.write (licit[i]);
        					document.write ("</th>");
        				}
        
        			</script>

        
        		</tr>
        		<tr>
        
        			<script>
        			   
        				for (var i = 0 ; i <= licit.length-1 ; i++) 
        				{ 
        					document.write ("<th bgcolor='#cacaca' align='center'>");
        					document.write ("PREÇO UNIT. R$");
        					document.write ("</th>");
        					document.write ("<th bgcolor='#cacaca' align='center'>");
        					document.write ("TOTAL R$");
        					document.write ("</th>");
        					document.write ("<th bgcolor='#cacaca' align='center'>");
        					document.write ("DESVIO %");
        					document.write ("</th>");
        					document.write ("<th bgcolor='#cacaca' align='center'>");
        					document.write ("DESCONTO %");
        					document.write ("</th>");
        				}
        
        			</script>
        
            </tr>
        </thead>
    
        <tbody>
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
        				<%else%>
        					<td align="right">
        						<%=FormatNumber(rs2("punitl" & i))%>
        						<%'=rs2("punitl" & i)%>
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
        
        </tbody>
    
    </table>
  </div>  
</div>





<%
Conn.close
set Conn = nothing
%>




</body>
</html>
