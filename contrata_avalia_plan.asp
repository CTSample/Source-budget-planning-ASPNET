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

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

<style>

#tabFarol > thead {
  	z-index: 3;
  	background-color: #396da0;
    position: sticky;
    top: 0;
    text-align: center;
    font-size: 11px;
}

#tabFarol > thead > tr > th.tcColFix{
  	z-index: 4;
    background-color: #396da0;
}

#tabFarol > thead > tr > th.tcColFix2{
  	z-index: 4;
    background-color: #396da0;
}

#tabFarol > thead > tr > th {
    color: #fff;
    overflow: hidden;
}

#tabFarol > tbody > tr {
  	background-color: #fff;
    font-size: 11px;
}

#tabFarol > tbody > tr > td {
    overflow: hidden;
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

/* Fixa as primeiras colunas ------------------------------------*/
           
#tabFarol{
        th.tcColFix:nth-child(1) {
            left: 0px;
        }
        
        td:nth-child(1) {
            left: 0px;
            z-index: 2;
            background-color: #fff;
        }
        
        th.tcColFix:nth-child(2) {
            left: 80px;
        }
        
        td:nth-child(2) {
            left: 80px;
            z-index: 2;
            background-color: #fff;
        }
        
        th.tcColFix:nth-child(3) {
            left: 390px;
        }
        
        td:nth-child(3) {
            left: 390px;
            z-index: 2;
            background-color: #fff;
        }
        
        th.tcColFix:nth-child(4) {
            left: 460px;
        }
        
        td:nth-child(4) {
            left: 460px;
            z-index: 2;
            background-color: #fff;
        }
        
        th.tcColFix:nth-child(5) {
            left: 525px;
        }
        
        td:nth-child(5) {
            left: 525px;
            z-index: 2;
            background-color: #fff;
        }
        
        th.tcColFix:nth-child(6) {
            left: 635px;
        }
        
        td:nth-child(6) {
            left: 635px;
            z-index: 2;
            background-color: #fff;
        }
        
        th.tcColFix:nth-child(7) {
            left: 745px;
        }
        
        td:nth-child(7) {
            left: 745px;
            z-index: 2;
            background-color: #fff;
        }
        
        
        
        
        
        th.tcColFix2:nth-child(1) {
            left: 745px;
        }
        
        th.tcColFix2:nth-child(2) {
            left: 855px;
        }
        
        td:nth-child(8) {
            left: 855px;
            z-index: 2;
            background-color: #fff;
        }
        
        th.tcColFix2:nth-child(3) {
            left: 965px;
        }
        
        td:nth-child(9) {
            left: 965px;
            z-index: 2;
            background-color: #fff;
        }
        
}



    .container {
        display: flex;
        justify-content: center;
        align-items: flex-end;
        height: 5vh;
    }
    svg {
        border: 0px solid #ccc;
    }
    .draggable {
        cursor: pointer;
    }
    .tooltip {
        position: absolute;
        background: #333;
        color: #fff;
        padding: 5px;
        border-radius: 3px;
        display: none;
    }                        

</style>

</head>


<body>

<%Session("menu") = "Avalia"%>
<!--#include file="_menu.asp"-->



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

<%
Campos = ""
Selec = ""
Wher = ""
Nulo = ""
Licitantes=""
QLicit=0

do while not rs1.eof
	
	QLicit = QLicit + 1
	
	Campos = Campos + ",l"& QLicit &".valor as punitl"& QLicit  &", Round(l"& QLicit &".valor*p.coeficiente,2) as totall"& QLicit

	Selec = Selec + ",(select codfrente, codservico, valor from sysorcorcamento where id_licitante = "& rs1("id") &") l" & QLicit

  if QLicit=1 then
     Wher = Wher + "(p.codfrente=l"& QLicit &".codfrente and p.codservicoantigo=l"& QLicit &".codservico)"
  else
     Wher = Wher + "and (p.codfrente=l"& QLicit &".codfrente and p.codservicoantigo=l"& QLicit &".codservico)"
  end if

	Nulo = Nulo + ",null,null"

	if QLicit = 1 then
		Licitantes = Licitantes + "'" + rs1("razao_social") + "'"
	else
		Licitantes = Licitantes +  "," + "'" + rs1("razao_social") + "'"
	end if

rs1.movenext
Loop

response.write "<script>licit = ["+ Licitantes +"];</script>"

%>

<%sql2 = "(select Right('0'+Cast(p.codfrente+p.counter as varchar(8)),8) as item, p.nome, p.codservico, p.unmed as unmed, p.coeficiente as quant, p.precounitario as punitsab, Round(p.precounitario*p.coeficiente,2) as totalsab "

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

    <%'=sql2%>
<%set rs2=conn.execute(sql2)%>


<!---LEGENDA----------------------------------------------------------------------------->

<div class="fixed-bottom">
  <div class="container">
      <div style="width: 250px;margin-right: 85px; margin-bottom: 5px; padding: 5px;padding-left: 20px;background-color:#fff;box-shadow: 5px 5px 5px #999;-webkit-border-radius:40px;font-size: 15px;" align="center">
          <div style="width: 200px;">
          <div class="form-check form-switch">
              <input class="form-check-input" type="checkbox" id="cbExibColPerc" name="colPerc" onclick="exibirColuna(this.name,this.checked);">
              <label class="form-check-label" for="cbExibColPerc"><b>Exibir percentuais</b></label>
          </div>
          </div>
      </div>  
      <div style="width: 550px;margin-right: 10px;margin-bottom: 5px;padding: 3px;background-color:#fff;box-shadow: 5px 5px 5px #999;-webkit-border-radius:40px;font-size: 11px;" align="center">
          <svg id="control" width="600" height="30">
              <!-- Linha de base -->
              <line x1="15" y1="20" x2="515" y2="20" stroke="#000" stroke-width="2"/>
              
              <!-- Marcas verticais para os percentuais -->
              <line x1="100" y1="15" x2="100" y2="25" stroke="#000" stroke-width="2"/>
              <line x1="180" y1="15" x2="180" y2="25" stroke="#000" stroke-width="2"/>
              <line x1="265" y1="15" x2="265" y2="25" stroke="#000" stroke-width="2"/>
              <line x1="350" y1="15" x2="350" y2="25" stroke="#000" stroke-width="2"/>
              <line x1="430" y1="15" x2="430" y2="25" stroke="#000" stroke-width="2"/>
  
              <!-- Textos de percentual abaixo das marcas 
              <text x="140" y="65" font-size="10" text-anchor="middle">10%</text>
              <text x="230" y="65" font-size="10" text-anchor="middle">20%</text>
              <text x="320" y="65" font-size="10" text-anchor="middle">30%</text>
              <text x="410" y="65" font-size="10" text-anchor="middle">40%</text>
              <text x="500" y="65" font-size="10" text-anchor="middle">50%</text>
              -->
  
              <!-- Seta no final da linha base -->
              <polygon points="150,5 170,10 150,5" fill="black"/>
  
              <!-- Pontos iniciais -->
              <circle cx="15" cy="20" r="5" fill="#000"/>
              <text x="15" y="15" font-size="12" text-anchor="middle">0%</text>
              
              <!-- Bolas com posições iniciais -->
              <circle id="ball1" class="draggable" cx="98" cy="20" r="10" fill="green"/>
              <text x="98" y="10" font-size="12" text-anchor="middle" id="value1">10%</text>
              
              <circle id="ball2" class="draggable" cx="181" cy="20" r="10" fill="yellow"/>
              <text x="181" y="10" font-size="12" text-anchor="middle" id="value2">20%</text>
              
              <circle id="ball3" class="draggable" cx="432" cy="20" r="10" fill="orange"/>
              <text x="432" y="10" font-size="12" text-anchor="middle" id="value3">50%</text>
          </svg>
      </div>
  </div>
</div>

<!------------------------------------------------------------------------------------>

<div style="width: 100%; height: 100px; padding: 5px;padding-right: 20px; padding-left: 20px;background-color:#fff;box-shadow: 5px 5px 5px #999;-webkit-border-radius:10px;">
    <table width="100%">
      <tr style="border-bottom: #ccc 1px solid;">
          <td align="left" width="10%"><b>Nº Contratação</b></td>
          <td id="nLicita" align="left" width="95%"><%=NumLicitacao %></td> 
      </tr>
      <tr>
          <td align="left" width="10%"><b>Objeto</b></td>
          <td id="objLicita" align="left" width="95%"><%=titLicitacao %></td>
      </tr>
    </table>
</div>

<!------------------------------------------------------------------------------------>

<div style="width: 100%;padding-left: 10px;padding-right: 10px;height: calc(100% - 200px);margin-top: 8px;">
  <div style="width: 100%;height: 100%;overflow: auto;">
    <TABLE border="0" id="tabFarol" align="center" class="table" width="100%" style="table-layout: fixed;">
        <colgroup>
            <col width="80px">
            <col width="310px">
            <col width="70px">
            <col width="65px">
            <col width="110px">
            <col width="110px">
            
            <col width="110px" class='colTotal1'>
            <col width="110px" class='colTotal1'>
            <col width="60px" class='colPerc'>
            
            <script>
        			   
  				for (var i = 0 ; i <= licit.length-1 ; i++) 
  				{ 
  					document.write ("<col width='110px' class='colTotal2'>");
                    document.write ("<col width='110px' class='colTotal2'>");
  					document.write ("<col width='60px' class='colPerc'>");
  					document.write ("<col width='60px' class='colPerc'>");
  				}
  
  			</script>
            
        </colgroup>
        
        <thead>
        	<tr>                                                   
               <th class="tcColFix" rowspan="2">
                    ITEM
               </th>
                <th class="tcColFix" rowspan="2">
                    ESPECIFICAÇÃO
                </th>
                <th class="tcColFix" rowspan="2">
                    Nº PREÇO
               </th>
               <th class="tcColFix" rowspan="2">
                    UNID.
               </th>
               <th class="tcColFix" rowspan="2">
                    QUANT.
               </th>
               <th class="tcColFix" rowspan="2">
                   MENOR VALOR
               </th>
    		   <th class="tcColFix" colspan="3">
                    SABESP
               </th>
        
       
        			<script>
        			   
        				for (var i = 0 ; i <= licit.length-1 ; i++) 
        				{ 
        					document.write ("<th colspan='4'>");
        					document.write (licit[i]);
        					document.write ("</th>");
        				}
        
        			</script>

        
        		</tr>
        		<tr>
                    <th class="tcColFix2">P. UNIT. R$</th>
                    <th class="tcColFix2">TOTAL R$</th>
                    <th class="tcColFix2" class='colPerc'>% Menor Valor</th>
                                                    
        			<script>                     
        			   
        				for (var i = 0 ; i <= licit.length-1 ; i++) 
        				{   
            					document.write ("<th>");
            					document.write ("P.UNIT. R$");
            					document.write ("</th>");
                                document.write ("<th>");
            					document.write ("TOTAL R$");
            					document.write ("</th>");
            					document.write ("<th class='colPerc'>");
            					document.write ("% Menor Valor");
            					document.write ("</th>");
                                document.write ("<th class='colPerc'>");
            					document.write ("% Sabesp");
            					document.write ("</th>");
        				}
        
        			</script>
        
            </tr>
        </thead>
    
        <tbody>
        	<%do while not rs2.eof%>
                <%MenorValor=0%>
        		<tr>
                    <td align="center">
        				<%=rs2("item")%>
        			</td>
                    <td align="left">
        				<%=rs2("nome")%>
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
            				<%=rs2("codservico")%>
            			</td>
    
         				<td align="center">
            				<%=rs2("unmed")%>
          				</td>
                        
                        <td align="right">
            				<%=FormatNumber(rs2("quant"))%>
          				</td>
                        
                        <td align="right">
          					&nbsp;
          				</td>
                        
          				<td align="right">
          					<%=FormatNumber(rs2("punitsab"))%>
                            <%
                                MenorValor=rs2("punitsab")
                            %>
          				</td>
                        
                        <td align="right">
          					<%=FormatNumber(rs2("totalsab"))%>   
          				</td>
                        
                        <td align="right">
          					&nbsp;
          				</td>
                                  
                    <%end if%>
                    
        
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
                                <%
                                    if CDbl(rs2("punitl" & i)) < CDbl(MenorValor) then
                                        
                                        MenorValor = rs2("punitl" & i)
                                        
                                    end if
                                %> 
        					</td>
                            <td align="right">
        						<%=FormatNumber(rs2("totall" & i))%>
        					</td>
        					<td align="right" <%if i = QLicit then%> id="c<%=Trim(rs2("codservico"))%>" menorValor="<%=MenorValor%>" <%end if%> >
        						&nbsp;
        					</td>
                            <td align="right">
        						&nbsp;
        					</td>
                        <%end if%>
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



<script>

// Obtém todas as linhas do tbody
var linhas = document.querySelectorAll('#tabFarol tbody tr');
var lic = 8;
var mv = 0;
var valor = 0;
var calc = 0;
var calcSabesp = 0;
var perc1 = 10;
var perc2 = 20;
var perc3 = 50;
 
function atualiza(){                                                                                                                                                                       
  for (var i = 0; i < linhas.length; i++) {  
    if (linhas[i].getElementsByTagName("td")[0].innerHTML.trim().slice(-2) != "00"){
        mv = parseFloat(document.getElementById("c"+linhas[i].getElementsByTagName("td")[2].innerHTML.trim()).getAttribute("menorValor").replace(",","."));
        vSabesp = parseFloat(linhas[i].getElementsByTagName("td")[6].innerHTML.trim().replace(/\./g,"").replace(",","."));
        
        linhas[i].getElementsByTagName("td")[5].innerHTML = mv.toLocaleString('pt-BR', {style: 'decimal', minimumFractionDigits: 2, maximumFractionDigits: 2});
            
        for (var j = 0 ; j <= licit.length ; j++){
            if (lic == 8){
                valor = linhas[i].getElementsByTagName("td")[lic-2].innerHTML.trim().replace(/\./g,"").replace(",",".");
            }else{
                valor = linhas[i].getElementsByTagName("td")[lic-3].innerHTML.trim().replace(/\./g,"").replace(",",".");
            }
            
            calc = ((valor/mv)-1)*100;
            calcSabesp = ((valor/vSabesp)-1)*100;
            
            if (lic == 8){
                linhas[i].getElementsByTagName("td")[lic].innerHTML = calc.toLocaleString('pt-BR', {style: 'decimal', minimumFractionDigits: 2, maximumFractionDigits: 2});
            }else{
                linhas[i].getElementsByTagName("td")[lic-1].innerHTML = calc.toLocaleString('pt-BR', {style: 'decimal', minimumFractionDigits: 2, maximumFractionDigits: 2});
                linhas[i].getElementsByTagName("td")[lic].innerHTML = calcSabesp.toLocaleString('pt-BR', {style: 'decimal', minimumFractionDigits: 2, maximumFractionDigits: 2});
            }
            
            if (calc <= perc1) {
                cor = '#B3FFE6';
            }else if (calc <= perc2) {
                cor = '#FFFFC8';
            }else if (calc <= perc3) {
                cor = '#FBE4C8';
            }else{
                cor = '#FFB6B6';
            } 
            
            linhas[i].getElementsByTagName("td")[lic].style.backgroundColor = cor;
            linhas[i].getElementsByTagName("td")[lic-1].style.backgroundColor = cor;
            linhas[i].getElementsByTagName("td")[lic-2].style.backgroundColor = cor;
            
            if (lic > 8){
                linhas[i].getElementsByTagName("td")[lic-3].style.backgroundColor = cor;
            }
            
            lic = lic + 4;
        }
        
        lic = 8;
    }
}
}

atualiza();

//-------------------------------------------------

function exibirColuna(obj,exibir) {
    
    const colunasOcultas = document.querySelectorAll("#tabFarol .colPerc");
    const colunasTot1 = document.querySelectorAll("#tabFarol .colTotal1");
    const colunasTot2 = document.querySelectorAll("#tabFarol .colTotal2");
    
    if (exibir){
        colunasOcultas.forEach(coluna => {
          //coluna.style.display = "table-cell";
          coluna.style.width = '60px';
        });
        colunasTot1.forEach(coluna => {
          coluna.style.width = '110px';
        });
        colunasTot2.forEach(coluna => {
          coluna.style.width = '110px';
        });
    }else{
        colunasOcultas.forEach(coluna => {
          //coluna.style.display = "none";
          coluna.style.width = '0px';
        });
        colunasTot1.forEach(coluna => {
          coluna.style.width = '140px';
        });
        colunasTot2.forEach(coluna => {
          coluna.style.width = '170px';
        });
    } 
}

//-------------------------------------------------

exibirColuna("colPerc",false); 

//-------------------------------------------------

const svg = document.getElementById('control');
        const tooltip = document.getElementById('tooltip');
        const maxPercent = 60; // Percentual máximo
        const lineStartX = 15; // X inicial da linha base
        const lineEndX = 515; // X final da linha base
        const lineWidth = lineEndX - lineStartX;

        // Ajuste os valores centrais das bolas para coincidir com as marcas percentuais
        function getBallValueFromPosition(x) {
            const svgRect = svg.getBoundingClientRect();
            const svgX = x - svgRect.left;
            const relativeX = svgX - lineStartX;
            const value = Math.round((relativeX / lineWidth) * maxPercent);
            return Math.max(0, Math.min(maxPercent, value));
        }

        function updateBallPosition(ball, valueText, x) {
            const svgRect = svg.getBoundingClientRect();
            const svgX = x - svgRect.left;
            const newValue = getBallValueFromPosition(x);
            const newX = lineStartX + (newValue / maxPercent) * lineWidth;
                   
            if (
            ((ball.id == "ball1") && (newX < parseFloat(document.getElementById("ball2").getAttribute("cx")))) ||
            ((ball.id == "ball2") && ( (newX < parseFloat(document.getElementById("ball3").getAttribute("cx"))) && (newX > parseFloat(document.getElementById("ball1").getAttribute("cx"))) )) ||
            ((ball.id == "ball3") && (newX > parseFloat(document.getElementById("ball2").getAttribute("cx"))))
            ){
                // Ajusta a posição da bola e o valor exibido
                ball.setAttribute('cx', newX);
                valueText.textContent = `${newValue}%`;
                valueText.setAttribute('x', newX);
                
                if (ball.id == "ball1"){perc1 = newValue;}
                if (ball.id == "ball2"){perc2 = newValue;}
                if (ball.id == "ball3"){perc3 = newValue;}
                atualiza();
            }
            
        }

        function onMouseMove(event) {
            if (selectedBall) {
                updateBallPosition(selectedBall.ball, selectedBall.valueText, event.clientX);
                tooltip.textContent = selectedBall.valueText.textContent;
                tooltip.style.left = `${event.clientX + 10}px`;
                tooltip.style.top = `${event.clientY + 10}px`;
                tooltip.style.display = 'block';
            }
        }

        function onMouseUp() {
            selectedBall = null;
            tooltip.style.display = 'none';
        }

        function onMouseDown(event) {
            const target = event.target;
            if (target.classList.contains('draggable')) {
                selectedBall = {
                    ball: target,
                    valueText: document.getElementById(`value${target.id.slice(-1)}`)
                };
                updateBallPosition(selectedBall.ball, selectedBall.valueText, event.clientX);
            }
        }

        svg.addEventListener('mousedown', onMouseDown);
        document.addEventListener('mousemove', onMouseMove);
        document.addEventListener('mouseup', onMouseUp);


</script>


</body>
</html>
