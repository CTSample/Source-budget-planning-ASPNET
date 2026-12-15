<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/Crypt.inc" -->
<!--#include file="include/ConverteValor.inc"-->

<%
function espaco(x)
y = ""
For i = 0 to x
  y = y & "&nbsp;"
Next
espaco = y
end function

if session("codgrupousuario") < 10 then
    Response.write "Acesso Negado.<br>"
    response.end
end if
%>



<%

    Set Rs=Server.CreateObject("ADODB.Recordset")

    Descricao = Request("Descricao") 
    tipoPesqValor = Request("tipoPesqValor")
    tipoPesqNum = Request("tipoPesqNum")
    dataI = Request("dataI")
    dataF = Request("dataF")
    'dataF = DateAdd("d",1,Request("dataF"))
    tipoLIC = Request("tipoLIC")
    modeloLIC = Request("modeloLIC")
    motivoLIC = Request("motivoLIC")
    listaOrcs = ""

%>

<html>
<head>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>
<script src="Ajax/ajax.js"></script>



<title>Licitações - Auditoria</title>

<style>
    #Carregando {
    z-index: 2001;
    }
</style>

<script LANGUAGE="javascript">

<!--#include file="Ajax/funcoes.js"-->

jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
});


//---------------------------------------------------------------------------------------------------


$(window).on("load", function(){
    Aguarde(false);
});


//---------------------------------------------------------------------------------------------------


// This code empowers all input tags having a placeholder and data-slots attribute
document.addEventListener('DOMContentLoaded', () => {
    for (const el of document.querySelectorAll("[placeholder][data-slots]")) {
        const pattern = el.getAttribute("placeholder"),
            slots = new Set(el.dataset.slots || "_"),
            prev = (j => Array.from(pattern, (c,i) => slots.has(c)? j=i+1: j))(0),
            first = [...pattern].findIndex(c => slots.has(c)),
            accept = new RegExp(el.dataset.accept || "\\d", "g"),
            clean = input => {
                input = input.match(accept) || [];
                return Array.from(pattern, c =>
                    input[0] === c || slots.has(c) ? input.shift() || c : c
                );
            },
            format = () => {
                const [i, j] = [el.selectionStart, el.selectionEnd].map(i => {
                    i = clean(el.value.slice(0, i)).findIndex(c => slots.has(c));
                    return i<0? prev[prev.length-1]: back? prev[i-1] || first: i;
                });
                el.value = clean(el.value).join``;
                el.setSelectionRange(i, j);
                back = false;
            };
        let back = false;
        el.addEventListener("keydown", (e) => back = e.key === "Backspace");
        el.addEventListener("input", format);
        el.addEventListener("focus", format);
        el.addEventListener("blur", () => el.value === pattern && (el.value=""));
    }
});


function fechaOpcoes(){
      var relat = document.getElementById("LicittLicita");
      var log = document.getElementById("LogLicita"); 
      
      relat.style.display = "none";
      log.style.display = "none";
}


function verifFechaLicita(){
var venc = 0
var ok = false
var rs = ""
$('select > option:selected').each(function() {
    if ( $(this).parent().get( 0 ).name == "status"){
        if( $(this).text() == "Vencedor"){
            ok = true;
            rs = $(this).attr("razao");
        }
    }
});
    if (ok==false){
        alert("Não existe uma licitante marcada como vencedora!");
    }
    else{
        fechaOpcoes();
        document.getElementById("FechaLicitaVenc").innerHTML = rs;
        $("#FecharLicita").modal("show");
    }
}


function listaLicitt_exec(codLicita, tipo, page, titulo)
{
      var exec = createXMLHTTP();
      
      
      fechaOpcoes();
      document.getElementById("page").value = page;
      document.getElementById("titRelatLicitt").innerHTML = titulo;
      document.getElementById("LicittLicita").style.display = "block";
    
	 
     exec.open("post", "Ajax/sysorc_principal_listalicitantes.asp?codLicitacao=" + codLicita + "&tipo=" + tipo, true); 
  
     exec.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
     
     //Serve para colocar o charset, corrigindo os caracteres especiais
     if (exec.overrideMimeType) {
            exec.overrideMimeType('text/xml; charset=iso-8859-1');
      }
  
     exec.onreadystatechange=function(){
                if (exec.readyState==4){
  
                  	//Coloca o conteúdo da consulta na DIV
                  		document.all.listaLicitt.innerHTML = exec.responseText;
                  		if (tipo == "verifFechaLicit"){
                          verifFechaLicita();
                      }
                }
    }
  
    exec.send(codLicita);
}



function exibeLog(codLicita)
{
      var exec = createXMLHTTP();
      
     exec.open("post", "Ajax/sysorc_principal_exibelog.asp?codLicitacao=" + codLicita, true); 
  
     exec.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
     
     //Serve para colocar o charset, corrigindo os caracteres especiais
     if (exec.overrideMimeType) {
            exec.overrideMimeType('text/xml; charset=iso-8859-1');
      }
  
     exec.onreadystatechange=function(){
                if (exec.readyState==4){
  
                  	//Coloca o conteúdo da consulta na DIV
                  		document.all.listaLogLicita.innerHTML = exec.responseText;
                }
    }
  
    exec.send(codLicita);
}



function ShowModal(qual,obj){
    var nLicita = obj.cells[0].textContent;
    var nLicitaModelo = "000.000/00-00"
    var posBarra = nLicita.trim().indexOf("/");
    var lenght = nLicita.trim().length;
    var nLicitaPadrao = nLicitaModelo.substring(0, 7-posBarra) + nLicita.trim() + nLicitaModelo.substring(7-posBarra+lenght,13);
    
    document.getElementById("nLicita").innerHTML = obj.cells[0].innerHTML;
    document.getElementById("rcLicita").innerHTML = obj.cells[1].innerHTML;
    document.getElementById("idPlanLicita").innerHTML = obj.cells[2].innerHTML;
    
    if (obj.cells.length == 4){
        document.getElementById("objLicita").innerHTML = obj.cells[3].innerHTML;
    }else{
        document.getElementById("objLicita").innerHTML = obj.cells[4].innerHTML;
    }
    
    document.getElementById("maLicita").innerHTML = obj.getAttribute('mesanoLicita');
    document.getElementById("tipoSGLLicita").innerHTML = obj.getAttribute('tipoSGLLicita');
    document.getElementById("modeloSGLLicita").innerHTML = obj.getAttribute('modeloSGLLicita');
    document.getElementById("motivoSGLLicita").innerHTML = obj.getAttribute('motivoSGLLicita');
    
    document.getElementById("edidLicita").value = obj.getAttribute('idLicita');
    
    document.getElementById("dadosLicita").value = obj.getAttribute('dados');
    
    document.getElementById("avisoArqsLicita").value = obj.getAttribute('avisoArqsLicita');
    
    document.getElementById("avisoArqsLicita_CL").value = obj.getAttribute('avisoArqsLicita_CL');
    
    var licModalImpr = document.getElementById("licModalImpr");
    var licttModal_1 = document.getElementById("licttModal_1");
    var relatsModal = document.getElementById("relatsModal");

    
    if (qual == "Fechada"){
      document.getElementById("OpcLicitaTitulo").innerHTML = "Encerradas";
      licModalImpr.style.display = "block";
      licttModal_1.style.display = "block";
      relatsModal.style.display = "block";
      avisoArqsLicita.style.display = "none";
      avisoArqsLicita_CL.style.display = "none";
    }
    
    $("#modalOpcLicita").modal("show");
    
}

function RelatNOVO(tipo){
  window.open('sysorc_relatorio_Planilha.asp?tipo='+ tipo +'&Dados='+document.getElementById("dadosLicita").value,'_blank','');
  //Aguarde(true);
}


function Aguarde(visivel){  
  //Modal de carregamento. Coloquei assim pq dava erro no carregamento.
  var locModal = document.getElementById("Carregando");
  
  if (visivel){
    locModal.style.backgroundColor = 'rgba(0,0,0,0.5)';
    locModal.style.display = "block";
    locModal.style.paddingRight = "17px";
    locModal.className="modal fade show"; 
  }
  else{
    locModal.style.display = "none";
  }
}


function maxLengthTA(obj, limit) {
      
  		if (obj.value.length >= limit) {
  			obj.value = obj.value.substring(0, limit-1);
  			alert("O campo suporta apenas 255 caracteres!");
  		}
}

</script>

<style>
/*
p {cursor: pointer;line-height:10px;font-size:10pt;text-indent: 5px}
a:link {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#0000FF";font-size:13px;text-decoration:underline}
a:active {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#0000FF";font-size:13px;text-decoration:underline}
a:visited {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#0000FF";font-size:13px;text-decoration:underline}
a:hover {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#000099";font-size:13px;text-decoration:underline}
*/

</style>

</head>


<body>

    <%Session("menu") = "Audit"%>
    <!--#include file="_menu.asp"-->
    

   
    <!-- Modal -Carregando-->
    <div class="modal fade" id="Carregando" tabindex="-1" role="dialog" aria-labelledby="Carregando" aria-hidden="true">
      <div class="modal-dialog modal-xl" role="document">
        <div class="modal-content" style="box-shadow: 0 0 0 0px black;border: none;background-color: rgb(0,0,0,0)">
          <div class="modal-body" id="divDetCarga" align="center">
                <br><br><br><br><br><br><br>
                <div class="spinner-border text-white" role="status" style="width: 5rem; height: 5rem;">
                  <span class="sr-only"></span>
                </div>
                <div style="-webkit-text-stroke-width: 0.8px;-webkit-text-stroke-color: #000;color: white;font-size: 2em;">
                    <b>Aguarde...</b>
                </div>
          </div>
        </div>
      </div>
    </div>
    
    
    <script>
        
        Aguarde(true);
    
    </script>
    
    <%="<script>document.getElementById('Carregando').modal = 'show';</script>"%>


    <div style="background-color:#fff;width: 80%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            <table width="90%" align="center">
                <tr>
                    <td width="100%" align="left" style="font-size:20px; color: #fff;">
                        Auditoria
                    </td>
                    
                </tr>
            </table>
        </div>
        
        
        <div style="background-color:#fff;padding-left: 20px;padding-right: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
              
              <form action="auditoria.asp" method="post" name="pesquisalicita" >
                        
                    		<table width="100%" border="0">
                            <tr> 
                          			<td width="45%"> 
                          			   <table width="100%" border="0">
                                        <tr> 
                                      			<td width="17%">
                                                <b>Objeto:</b>
                                      			</td>
                                      			<td width="83%" colspan="2">
                                                <input type="text" class="form-control" name="Descricao" placeholder="Digite uma parte do objeto">
                                      			</td>
                                        </tr>
                                        <tr> 
                                      			<td width="17%">
                                      			    <button type="button" class="btn btn-success btn-sm" onclick="Aguarde(true);document.exportaCSV.submit();Aguarde(false);">Exportar</button>  
                                      			</td>
                                      			<td width="63%" align="center">
                                      			    <b>Listar:</b>
                                           
                                                <select name="limiteLICS" >
                                                    <option value="10" <%if ((CInt(Request("limiteLICS")) = 10) or (CInt(Request("limiteLICS")) = 0)) then response.write(" selected") end if%>>10</option>
                                                    <option value="20" <%if CInt(Request("limiteLICS")) = 20 then response.write(" selected") end if%>>20</option>
                                                    <option value="30" <%if CInt(Request("limiteLICS")) = 30 then response.write(" selected") end if%>>30</option>
                                                    <option value="40" <%if CInt(Request("limiteLICS")) = 40 then response.write(" selected") end if%>>40</option>
                                                    <option value="80" <%if CInt(Request("limiteLICS")) = 80 then response.write(" selected") end if%>>80</option>
                                                    <option value="150" <%if CInt(Request("limiteLICS")) = 150 then response.write(" selected") end if%>>150</option>
                                                    <option value="1000" <%if CInt(Request("limiteLICS")) = 1000 then response.write(" selected") end if%>>1000</option>
                                                </select> 
                                      			</td>
                                      			<td align="right" width="20%">
                                                <button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                                      			</td>
                                        </tr>
                                  </table>
                          			</td>
                          			&nbsp;&nbsp;&nbsp;
                                    
                          			<td width="20%" style="padding-left: 20px;"> 
                          			   <table width="100%" border="0">
                                        <tr> 
                                      			<td colspan="2">
                                                <b>Período:</b> &nbsp;&nbsp;
                                                <button type="button" class="btn btn-secondary btn-sm" onclick="document.pesquisalicita.dataI.value='';document.pesquisalicita.dataF.value='';">Limpar datas</button>
                                      			</td>
                                        </tr>
                                        <tr> 
                                      			<td width="10%" align="left"> 
                                      			    <b>DE:</b> 
                                      			</td>
                                      			<td width="90%"> 
                                      			    <input id="date" value="<%=dataI%>" type="date" style="width:150px" name="dataI" id="dataI"> 
                                      			</td>
                                        </tr>
                                        <tr> 
                                      			<td align="left"> 
                                      			    <b>A:</b>
                                      			</td>
                                      			<td> 
                                      			    <input id="date" value="<%=dataF%>" type="date" style="width:150px" name="dataF" id="dataF">
                                      			</td>
                                        </tr>
                                   </table>
                          			</td>
                          			
                          			<td width="25%"> 
                          			   <table width="100%" border="0">
                                        <tr> 
                                      			<td width="15%">
                                                <b>Tipo:</b>
                                      			</td>
                                      			<td width="85%">
                                                <select name="tipoLIC" >
                                                    <option value="" <%if Request("tipoLIC") = "" then response.write(" selected") end if%>>Todos</option>
                                                    <option value="Materiais/Equipamentos" <%if Request("tipoLIC") = "Materiais/Equipamentos" then response.write(" selected") end if%>>Materiais/Equipamentos</option>
                                                    <option value="Serviços Gerais" <%if Request("tipoLIC") = "Serviços Gerais" then response.write(" selected") end if%>>Serviços Gerais</option>
                                                    <option value="Obras" <%if Request("tipoLIC") = "Obras" then response.write(" selected") end if%>>Obras</option>
                                                    <option value="Serviços de Engenharia" <%if Request("tipoLIC") = "Serviços de Engenharia" then response.write(" selected") end if%>>Serviços de Engenharia</option>
                                                </select> 
                                      			</td>
                                        </tr>
                                        <tr> 
                                      			<td width="15%"> 
                                      			    <b>Modelo:</b>
                                      			</td>
                                      			<td width="85%"> 
                                                <select name="modeloLIC" >
                                                    <option value="" <%if Request("modeloLIC") = "" then response.write(" selected") end if%>>Todos</option>
                                                    <option value="CP" <%if Request("modeloLIC") = "CP" then response.write(" selected") end if%>>CP</option>
                                                    <option value="CV" <%if Request("modeloLIC") = "CV" then response.write(" selected") end if%>>CV</option>
                                                    <option value="DV" <%if Request("modeloLIC") = "DV" then response.write(" selected") end if%>>DV</option>
                                                    <option value="LI" <%if Request("modeloLIC") = "LI" then response.write(" selected") end if%>>LI</option>
                                                    <option value="LO" <%if Request("modeloLIC") = "LO" then response.write(" selected") end if%>>LO</option>
                                                    <option value="PG" <%if Request("modeloLIC") = "PG" then response.write(" selected") end if%>>PG</option>
                                                    <option value="TP" <%if Request("modeloLIC") = "TP" then response.write(" selected") end if%>>TP</option>
                                                </select>
                                      			</td>
                                        </tr>
                                        <tr> 
                                      			<td width="15%"> 
                                      			    <b>Motivo:</b>
                                      			</td>
                                      			<td width="85%"> 
                                                <select name="motivoLIC" >
                                                    <option value="" <%if Request("motivoLIC") = "" then response.write(" selected") end if%>>Todos</option>
                                                    <option value="Contratada" <%if Request("motivoLIC") = "Contratada" then response.write(" selected") end if%>>Contratada</option>
                                                    <option value="Deserta" <%if Request("motivoLIC") = "Deserta" then response.write(" selected") end if%>>Deserta</option>
                                                    <option value="Revogada" <%if Request("motivoLIC") = "Revogada" then response.write(" selected") end if%>>Revogada</option>
                                                    <option value="Encerrada" <%if Request("motivoLIC") = "Encerrada" then response.write(" selected") end if%>>Encerrada</option>
                                                    <option value="Anulada" <%if Request("motivoLIC") = "Anulada" then response.write(" selected") end if%>>Anulada</option>
                                                    <option value="Retirada" <%if Request("motivoLIC") = "Retirada" then response.write(" selected") end if%>>Retirada</option>
                                                    <option value="Fracassada" <%if Request("motivoLIC") = "Fracassada" then response.write(" selected") end if%>>Fracassada</option>
                                                    <option value="Unificada" <%if Request("motivoLIC") = "Unificada" then response.write(" selected") end if%>>Unificada</option>
                                                </select>
                                      			</td>
                                        </tr>
                                   </table>
                          			</td>
                          			
                          			<td width="10%"> 
                          			   <table width="100%" border="0">
                                        <tr> 
                                      			<td>
                                                <select name="tipoPesqNum" style="height: 39px;width: 100%;">
                                                    <option value="NL">Nº Licitação</option>
                                                    <option value="RC">Nº RC</option>
                                                    <option value="ID">ID Planilha</option>
                                                </select> 
                                      			</td>
                                        </tr>
                                        <tr> 
                                      			<td> 
                                      			    <input type="text" class="form-control" name="tipoPesqValor" placeholder="000000000">
                                      			</td>
                                        </tr>
                                   </table>
                          			</td>
                            </tr>
                        </table>
                        
              </form>
              
              <div style="width: 100%;height: 75%;overflow-y: scroll;" align="center"> 
               
                       <%
                            if Request("limiteLICS") = "" then
                               limite = "top 10"
                            elseif ((dataI <> "") and (dataF <> "")) then
                               limite = "top 100000"
                            else
                               limite = "top " & Request("limiteLICS") 
                            end if
                            
                            pesqnum = ""
                            pesqnum_req = ""
                            
                            if tipoPesqValor <> "" then
                               if tipoPesqNum = "NL" then
                                  pesqnum = " and lic.numero like '%"& tipoPesqValor &"%'"
                                  pesqnum_req = " and lic.numero like '%"& tipoPesqValor &"%'"
                               end if
                               if tipoPesqNum = "ID" then
                                  pesqnum = " and lic.codorcamento = "& tipoPesqValor
                                  pesqnum_req = " and lic.codorcamento = "& tipoPesqValor
                               end if
                               if tipoPesqNum = "RC" then
                                  pesqnum = " and lic.RC_SiiS like '%"& tipoPesqValor &"%'"
                                  pesqnum_req = " and lic.RC_SiiS like '%"& tipoPesqValor &"%'"
                               end if
                            end if
                            
                            SQL = " Select "& limite &" lic.codorcamento, lic.id, lic.numero, lic.RC_SiiS, lic.titulo, un.nome as nomeun, lic.codunautoriz, (right(orc.datai0,2)+'/'+left(orc.datai0,4)) as datai0, lic.mesanoproposta," 
                            SQL = SQL & " lic.Dt_Fechamento, IsNull(SGL.SituacaoGeral,'') as SG, IsNull(SGL.Situacao,'') as Situacao, IsNull(SGL.Tipo,'') as Tipo, IsNull(SGL.Motivo, '') as Motivo, IsNull(SGL.Modelo,'') as Modelo"
                            SQL = SQL & " from SysorcLicitacao lic"
                            SQL = SQL & " inner join orcamento orc ON lic.codorcamento=orc.codorcamento"
                            SQL = SQL & " inner join unidadenegocio un ON orc.codadmin = un.codun"
                            SQL = SQL & " left join SGL_Dados SGL ON lic.RC_SiiS=SGL.RC"
                            SQL = SQL & " where (fechada=1 or Situacao='Encerradas')"
                            
                            
                            sql_req = " Select "& limite &" lic.codorcamento" 
                            sql_req = sql_req & " from spo.dbo.SysorcLicitacao lic"
                            sql_req = sql_req & " inner join spo.dbo.orcamento orc ON lic.codorcamento=orc.codorcamento"
                            sql_req = sql_req & " inner join spo.dbo.unidadenegocio un ON orc.codadmin = un.codun"
                            sql_req = sql_req & " left join spo.dbo.SGL_Dados SGL ON lic.RC_SiiS=SGL.RC"
                            sql_req = sql_req & " where (lic.fechada=1 or SGL.Situacao='Encerradas')"
                            
                            
                            if Descricao <> "" then
                               SQL = SQL & " and lic.titulo like '%"& Descricao &"%'"
                               sql_req = sql_req & " and lic.titulo like '%"& Descricao &"%'"
                            end if  
                            
                            if ((dataI <> "") and (dataF <> "")) then 
                               SQL = SQL & " and (lic.Dt_Fechamento BETWEEN '"& dataI &"' and '"& dataF &"')"
                               sql_req = sql_req & " and (lic.Dt_Fechamento BETWEEN '"& dataI &"' and '"& dataF &"')"
                               'SQL = SQL & " and (lic.Dt_Fechamento BETWEEN '"& dataI &"' and DATEADD(d,1,'"& dataF &"'))"
                               'sql_req = sql_req & " and (lic.Dt_Fechamento BETWEEN '"& dataI &"' and DATEADD(d,1,'"& dataF &"'))"
                            end if
                            
                            if tipoLIC <> "" then
                                SQL = SQL & " and SGL.Tipo='"& tipoLIC &"'"
                                sql_req = sql_req & " and SGL.Tipo='"& tipoLIC &"'"
                            end if
                            
                            if modeloLIC <> "" then
                                SQL = SQL & " and SGL.Modelo='"& modeloLIC &"'"
                                sql_req = sql_req & " and SGL.Modelo='"& modeloLIC &"'"
                            end if
                            
                            if motivoLIC <> "" then
                                SQL = SQL & " and SGL.Motivo like '%"& motivoLIC &"%'"
                                sql_req = sql_req & " and SGL.Motivo like '%"& motivoLIC &"%'"
                            end if
                            
                            SQL = SQL & pesqnum
                            sql_req = sql_req & pesqnum_req
                            
                            SQL = SQL & " order by lic.Dt_Fechamento DESC, CAST(Substring(lic.numero,PATINDEX('%/%', lic.numero)+1,2) AS INT) DESC," 
                            SQL = SQL & " CAST(REPLACE(Substring(lic.numero,1,PATINDEX('%/%', lic.numero)-1),'.','') AS INT) DESC, lic.codorcamento DESC"
                            
                            sql_req = sql_req & " order by lic.Dt_Fechamento DESC, CAST(Substring(lic.numero,PATINDEX('%/%', lic.numero)+1,2) AS INT) DESC," 
                            sql_req = sql_req & " CAST(REPLACE(Substring(lic.numero,1,PATINDEX('%/%', lic.numero)-1),'.','') AS INT) DESC, lic.codorcamento DESC"
                            
                            Set RS = CONN.Execute(SQL) 
                            
                            CONN.Execute("update SysOrcLicitacao set Audit=0") 
                            CONN.Execute("update SysOrcLicitacao set Audit=1 where codorcamento IN (" & sql_req & ")")
                            
                            'response.write("update SysOrcLicitacao set Audit=1 where codorcamento IN (" & sql_req & ")")
                       %>
                       
                       
                       <table border="0" bordercolor="#000099" align="center" width="100%" class="table table-sm table-bordered table-hover">
                              <thead>
                                  <tr align="center" valign="middle" bgcolor="#000099" style="color: #fff;font-size:13px;"> 
                                      <td width="10%" align="center"> 
                                            <b>Nº Licitação</b>
                                      </td>
                                      
                                      <td width="8%" align="center"> 
                                            <b>Nº RC</b>
                                      </td>
                                      
                                      <td width="8%" align="center"> 
                                            <b>ID Planilha</b>
                                      </td>
                                      
                                      <td width="2%" align="center">&nbsp;</td>
                                      
                                      <td width="65%" align="center"> 
                                            <b>Objeto</b>
                                      </td>
                                      
                                      <td width="7%" align="center">
                                          <b>Fecham.</b>
                                      </td>
                                      
                                  </tr>
                              </thead>
                              
                              <thead>
                              <tr valign="middle" align="center" style="font-size:15px;background-color:#191; color: #fff;height: 30px;">
                                  <td colspan="6">
                                      <b>Encerradas</b>
                                  </td>
                              </tr>
                              </thead>
                              
                              <%Contador = 0%>
                              
                              <%Do While (not RS.Eof)%>
                                  <%
                                      if listaOrcs <> "" then
                                         listaOrcs = listaOrcs & "," & RS("CodOrcamento") 
                                      else
                                         listaOrcs = RS("CodOrcamento")  
                                      end if
                                  %>
                          
                                  <tr style="font-size:12px;cursor: hand;" idLicita="<%=RS("id")%>" numLicita="<%=RS("numero")%>" tipoSGLLicita="<%=RS("Tipo")%>" modeloSGLLicita="<%=RS("Modelo")%>" motivoSGLLicita="<%=RS("Motivo")%>" mesanoLicita="<%=RS("datai0")%>" mesanoProposta="<%=RS("mesanoproposta")%>" unAutoriz="<%=RS("codunautoriz")%>" dados="<% =Replace(RS("titulo"),chr(34),chr(147))&"@"&RS("datai0")&"@"&RS("codorcamento")&"@"&RS("numero")&"@"&RS("nomeun")&"@"&RS("id")&"@"&RS("mesanoproposta") %>" onclick='ShowModal("Fechada",this);'>
                                  
                                      <td align="center" valign="middle">
                                          <% if RS("numero") = "0/00" then %>
                                              <% if not IsNull(RS("RC_SiiS")) then %>
                                                  INEXIGIBILIDADE
                                              <% end if %>
                                          <% else %>
                                              <%=RS("numero")%>
                                          <% end if %>
                                      </td>
                                      <td align="center" valign="middle">
                                          <% if not IsNull(RS("RC_SiiS")) then %>
                                              <%=RS("RC_SiiS")%>
                                          <% end if %>
                                      </td>
                                      <td align="center" valign="middle">
                                          <%=RS("CodOrcamento")%>
                                      </td>
                                      
                                      
                                      <td valign="middle" width="2%">
                                          <%if RS("SG") = 1 then%>
                                              <span class="badge badge-dark" style="background-color: #00f;" data-toggle="tooltip" data-bs-placement="right" title="Disponível para início no SGL">
                                                  L
                                              </span>
                                          <%end if%>
                                          
                                          <%if Left(RS("Motivo"),1) <> "" then%>
                                                <%
                                                    Select Case Left(RS("Motivo"),1)
                                                       Case "F"
                                                          cor="f00"
                                                       Case "C"
                                                          cor="0b0"
                                                        Case "A"
                                                          cor="bb0"
                                                        Case "R"
                                                          cor="7E3FAF"
                                                        Case "T"
                                                          cor="000"
                                                        Case "U"
                                                          cor="48899F"
                                                        Case "D"
                                                          cor="B25600"
                                                        Case "E"
                                                          cor="A5A69F"
                                                    End Select
                                                %>
                                                <span class="badge badge-dark" style="background-color: #<%=cor%>;" data-toggle="tooltip" data-bs-placement="right" title="<%=RS("Motivo")%>">
                                                    <%=Left(RS("Motivo"),1)%>
                                                </span>
                                                
                                          <%end if%>
                                      </td>
                                      
                                      <td valign="middle">
                                          <%=RS("Titulo")%>
                                      </td>
                                      
                                      <td valign="middle" align="center">
                                          <%=Day(RS("Dt_Fechamento"))&"/"&Month(RS("Dt_Fechamento"))&"/"&Year(RS("Dt_Fechamento"))%>
                                      </td>
                                      
                                      
                                  </tr>
                              <% 
                              Contador = Contador + 1
                              RS.MoveNext
                              Loop
                              
                              '-----RS.MoveFirst
                              %>
                       </table>
              </div><div align="right">Total: <%=Contador%></div>
              
              
        </div>
        
    </div>
    
    
    <form action="sysorc_exportalic_CSV.asp" method="post" name="exportaCSV">
        <input type="hidden" id="listaOrcs" name="listaOrcs" value="<%=listaOrcs%>">
        <input type="hidden" id="sql" name="sql" value="<%=sql_req%>">
    </form>







<!-- Modal -->
<div class="modal fade" id="modalOpcLicita" tabindex="-1" role="dialog" aria-labelledby="lbOpcLicita" aria-hidden="true">
  <div class="modal-dialog modal-xl" role="document">
    <div class="modal-content">
      <div class="modal-header" style="background-color:#396da0;color : fff;height: 48px;">
        <h5 class="modal-title" id="modalOpcLicitaLabel"><div id="OpcLicitaTitulo"></div></h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#modalOpcLicita").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body">
            
            <div id="CabecLicita">

                <table width="100%">
                    <tr style="border-bottom: #ccc 1px solid;">
                        <td align="left" width="15%"><b>Nº Licitação</b></td>
                        <td id="nLicita" align="left" width="45%"></td>
                        
                        <td align="left" width="10%"><b>Tipo</b></td>
                        <td id="tipoSGLLicita" align="left" width="30%"></td>
                    </tr>
                    <tr style="border-bottom: #ccc 1px solid;">
                        <td align="left"><b>RC</b></td>
                        <td id="rcLicita" align="left"></td>
                        
                        <td align="left"><b>Modelo</b></td>
                        <td id="modeloSGLLicita" align="left"></td>
                    </tr>
                    <tr style="border-bottom: #ccc 1px solid;">
                        <td align="left"><b>ID Planilha</b></td>
                        <td id="idPlanLicita" align="left"></td>
                        
                        <td align="left"><b>Motivo</b></td>
                        <td id="motivoSGLLicita" align="left"></td>
                    </tr>
                    <tr style="border-bottom: #ccc 1px solid;">
                        <td align="left" valign="top"><b>Objeto</b></td>
                        <td id="objLicita" align="left" colspan="3"></td>
                    </tr>
                    <tr style="border-bottom: #ccc 1px solid;">
                        <td align="left"><b>Mês/Ano Licitação</b></td>
                        <td id="maLicita" align="left" colspan="3"></td>
                    </tr>
                     
                </table>
                
            </div>
            
            <br>
            
            <div id="OpcoesLicita">
                <input type="hidden" id="dadosLicita" name="dadosLicita">
                <input type="hidden" id="edidLicita" name="edidLicita">
                <input type="hidden" id="page" name="page">
                
                
                <table width="100%" cellpadding="10">
                    <tr>
                            <td align="center" width="12%">
                                &nbsp;
                            </td>
                            <td align="center" width="25%">
                              <div class="dropdown">
                                    <button class="btn btn-dark dropdown-toggle" style="height: 45px; width: 200px !important;font-size:17px;" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
                                        L I C I T A Ç Ã O
                                    </button>
                                    <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                                        
                                                <div id="licModalImpr">
                                                    <li><a class="dropdown-item" href="javascript:RelatNOVO('CP');"><img src="img/pdf.png"> &nbsp; Impressão Planilha COM PREÇOS</a></li>
                                                    <li><a class="dropdown-item" href="javascript:RelatNOVO('SP');"><img src="img/pdf.png"> &nbsp; Impressão Planilha SEM PREÇOS</a></li>
                                                </div>
                                    </ul>
                              </div>
                          </td>
                          
                          <td align="center" width="26%">
                              <div class="dropdown">
                                    <button class="btn btn-dark btn-lg btn-block dropdown-toggle" style="height: 45px; width: 200px !important;font-size:17px;" type="button" id="dropdownMenuButton2" data-bs-toggle="dropdown" aria-expanded="false">
                                        L I C I T A N T E S
                                    </button>
                                    <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                                        
                                        <div id="licttModal_1">
                                            <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'planlicit', 'sysorc_relatorio_planlicit.asp', this.innerHTML);"><img src="img/pdf.png"> &nbsp; Impressão Planilha Licitante</a></li>
                                            <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'relat', 'sysorc_exporta_licitante3.asp', this.innerHTML);"><img src="img/excel.png" width="17px"> &nbsp; Exportação Planilha Licitante</a></li>
                                        </div>
                                        
                                    </ul>
                              </div>
                          </td>
                          
                          <td align="center" width="25%">
                              <div class="dropdown">
                                    <button class="btn btn-dark btn-lg btn-block dropdown-toggle" style="height: 45px; width: 200px !important;font-size:17px;" type="button" id="dropdownMenuButton2" data-bs-toggle="dropdown" aria-expanded="false">
                                        R E L A T Ó R I O S
                                    </button>
                                    <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                                        
                                                <div id="relatsModal">
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:window.open('sysorc_relatorio_09_01.asp?codlicitacao='+document.getElementById('edidLicita').value)">Análise de Propostas Comerciais</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'relat', 'sysorc_relatorio_02_01_01.asp', this.innerHTML);">Planilha - Sintético Geral por Empresa</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'relat', 'sysorc_relatorio_03_01_01b.asp', this.innerHTML);">Planilha - Analítico Geral por Empresa</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'relat', 'sysorc_relatorio_05_01_01.asp', this.innerHTML);">Desvio - Sintético Geral por Empresa</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'relat', 'sysorc_relatorio_08_01_01.asp', this.innerHTML);">Desvio - Analítico Geral por Empresa</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'relat', 'sysorc_relatorio_15_01_01.asp', this.innerHTML);">Desvio de Preços</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:window.open('sysorc_relatorio_16_01.asp?codlicitacao='+document.getElementById('edidLicita').value)">Geral - Sabesp x Licitantes</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:window.open('sysorc_relatorio_10_01.asp?codlicitacao='+document.getElementById('edidLicita').value)">Limite Inexequível</a></li>
                                                </div>
                                                
                                                <li><a class="dropdown-item" href="#" onclick="javascript:fechaOpcoes();exibeLog(document.getElementById('edidLicita').value);document.getElementById('LogLicita').style.display = 'block';">LOG da Licitação</a></li>
                                        
                                    </ul>
                              </div>
                          </td>
                          <td align="center" width="12%">
                                &nbsp;
                          </td>
                    </tr>
                     
                </table>
                
            </div>
            
            
            <div id="LicittLicita">
                
                    <table width="100%" cellpadding="10">
                        <tr style="background-color:#396da0;color : fff">
                            <td>
                                <b><div id="titRelatLicitt"></div></b>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="listaLicitt"></div>  
                            </td>
                        </tr>
                    </table>
                
            </div>
            
            
            <div id="LogLicita">
                
                    <table width="100%" cellpadding="10">
                        <tr style="background-color:#396da0;color : fff">
                            <td colspan="5">
                                <b>Log da Licitação</b>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <div id="listaLogLicita"></div>
                            </td>
                        </tr>
                    </table>
                
            </div>
            
            <div id="avisoArqsLicita">
                <div class="alert alert-warning" role="alert">
                    Ao gerar os arquivos "Planilha com preços", "Planilha sem preços" e "*.spo", encaminhe-os para área de licitações e aguarde o arquivo de retorno (*.ret) das licitantes.
                </div>
            </div>
            
            <div id="avisoArqsLicita_CL">
                <div class="alert alert-warning" role="alert">
                     Com os arquivos das licitantes carregados, avalie os relatórios SPO e defina o "vencedor" através da opção "Mudança de Status de Licitante".
                </div>
            </div>
            
            <div id="msgRetorno" align="center">
                <h4 style="color : #f00" id="msgRetornoTexto"></h4>
            </div>
                        
      </div>

    </div>
  </div>
  
  
  <!--DESCARREGA DIV's--------------------------------->
  <script>
      fechaOpcoes();
            
      $(document).ready(function(){
        $('#modalOpcLicita').on('hidden.bs.modal', function(){
          fechaOpcoes();
        });
      });
      
  </script>

</div>


</body>
</html>
