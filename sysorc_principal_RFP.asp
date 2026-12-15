<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/Crypt.inc" -->
<!--#include file="include/ConverteValor.inc"-->

<%

Server.ScriptTimeout=950000000
conn.CommandTimeout=950000000


function espaco(x)
y = ""
For i = 0 to x
  y = y & "&nbsp;"
Next
espaco = y
end function

if session("codgrupousuario") < 3 then
        Response.write "Acesso Negado.<br>"
        response.end
end if
%>



<%

    Set Rs=Server.CreateObject("ADODB.Recordset")
    
    Descricao = Request("Descricao") 
    tipolicita = Request("tipolicita")
    tipoPesqValor = Request("tipoPesqValor")
    tipoPesqNum = Request("tipoPesqNum")
    tipoLIC = Request("tipoLIC")
    modeloLIC = Request("modeloLIC")
    motivoLIC = Request("motivoLIC")

%>

<html>
<head>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>
<script src="Ajax/ajax.js"></script>



<title>Contratações</title>


<script LANGUAGE="javascript">

<!--#include file="Ajax/funcoes.js"-->

jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
});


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



function sleep(miliseconds) {
    var currentTime = new Date().getTime();
    while (currentTime + miliseconds >= new Date().getTime()) {
    }
}



function readFiles(files){
    lic = false;
    orc = false;
    erro = false;
    var bar = document.getElementById("btArqsRetorno");
    
    if (files.length == 2 ){
    
        for (var i = 0; i < files.length; i++) {
            if (files[i].name.toLowerCase() == "retorno.lic"){
                readFile(files[i],"LIC");
                lic = true;
            }
            else if (files[i].name.toLowerCase() == "retorno.orc"){
                readFile(files[i],"ORC");
                orc = true;
            }
        }
        
        if (lic && orc){
            //return true;
            bar.style.display = "block";
        }
        else{
            //alert("Selecione os arquivos retorno.lic e retorno.orc");
            erro  = true;
            bar.style.display = "none";
            document.getElementById("msgRetornoTexto").innerHTML = "Arquivos inválidos. Selecione os arquivos retorno.lic e retorno.orc.";
            //return false;
            
        }
    
    }
    else{
        //alert("Selecione os arquivos retorno.lic e retorno.orc");
        erro = true;
        bar.style.display = "none";
        document.getElementById("msgRetornoTexto").innerHTML = "Arquivos inválidos. Selecione os arquivos retorno.lic e retorno.orc.";
        //return false;
    }
    
    if (erro == true){
        //alert("Selecione os arquivos retorno.lic e retorno.orc");
        bar.style.display = "none";
        document.getElementById("msgRetorno").style.display = "block";
        document.getElementById("retornoLIC").value = "";
        document.getElementById("retornoORC").value = "";
    }
    else{
        document.getElementById("msgRetorno").style.display = "none";
    }
}




function readFile(file, qual) {
  var bar2 = document.getElementById("btArqRetorno");
  bar2.style.display = "none";
  
  // Check if the file is an image.
  const reader = new FileReader();
  document.getElementById("retornoLIC").value = "";
  document.getElementById("retornoORC").value = "";
  
  reader.addEventListener('load', (event) => {
    if (qual == "LIC"){
        document.getElementById("retornoLIC").value = event.target.result;
    }
    if (qual == "RET"){
        document.getElementById("retornoRET").value = event.target.result;
        bar2.style.display = "block";
    }
    else{
        document.getElementById("retornoORC").value = event.target.result;
    }
  });
  //reader.readAsText(file);
  reader.readAsBinaryString(file);
}



function teste(lic){
var venc = 0
var erro = false
$('select > option:selected').each(function() {
    if ( $(this).parent().get( 0 ).name == "status"){
        if( $(this).text() == "Vencedor"){
            venc++;
        }
        
        if ( venc == 2 ){
            erro = true;
            lic.value = null;
        }
        
    }
});
    if (erro){alert("Erro. Já existe um fornecedor marcado como vencedor!");}
}





function fechaOpcoes(){
      var edicao = document.getElementById("EdicaoLicita"); 
      var reabre = document.getElementById("ReabreLicita"); 
      var receb = document.getElementById("RecebArqsLicita");
      var recebUnico = document.getElementById("RecebArqLicita");
      var relat = document.getElementById("LicittLicita");
      var car = document.getElementById("campoArqsRetorno");
      var mar = document.getElementById("msgRetorno");
      var log = document.getElementById("LogLicita"); 
      var bar = document.getElementById("btArqsRetorno");
      var bar2 = document.getElementById("btArqRetorno");
      
      edicao.style.display = "none";
      reabre.style.display = "none";
      receb.style.display = "none";
      recebUnico.style.display = "none";
      relat.style.display = "none";
      car.style.display = "none";
      mar.style.display = "none";
      log.style.display = "none";
      bar.style.display = "none";
      bar2.style.display = "none";
}


function verifFechaLicita(codLicita){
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
        alert("Não existe um fornecedor marcado como vencedor!");
    }
    else{
        fechaOpcoes();
        document.getElementById("FechaLicitaVenc").innerHTML = rs;
        
        $.get('ajax/total_licitante.asp?codLicita='+codLicita, function(resultado){  }, 'html')
            .done(function(resultado) {
                resposta = resultado;
                
                if (resposta == "") { 
                    resposta = "Erro!";
                }else{
                    document.getElementById("FechaLicitaValor").innerHTML = resposta;
                }
            });
        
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
                          verifFechaLicita(codLicita);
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
    
    if (nLicita.trim() != "INEXIGIBILIDADE"){
        document.getElementById("edNLicita").value = nLicitaPadrao;
    }
    else{
        document.getElementById("edNLicita").value = nLicitaModelo;
    }
    
    document.getElementById("edNRC").value = obj.cells[1].textContent.trim();
    
    document.getElementById("edidLicita").value = obj.getAttribute('idLicita');
    
    document.getElementById("idLicitaRecebArqs").value = obj.getAttribute('idLicita');
    
    document.getElementById("numLicitaRecebArqs").value = obj.getAttribute('numLicita');
    
    document.getElementById("idLicitaRecebArq").value = obj.getAttribute('idLicita');
    
    document.getElementById("numLicitaRecebArq").value = obj.getAttribute('numLicita');
    
    document.getElementById("numRCRecebArq").value = obj.getAttribute('numRCLicita');
    
    document.getElementById("idLicitaEdicao").value = obj.getAttribute('idLicita');
    
    document.getElementById("idLicitaReabre").value = obj.getAttribute('idLicita');

    document.getElementById("edProposta").value = obj.getAttribute('mesanoProposta');
    
    //03/07/24 - Tirei por conta da privatização
    //if (obj.getAttribute("chkobras") == "False") {                                                    
    //    document.getElementById("checkobras").checked = false;
    //} else{
    //    document.getElementById("checkobras").checked = true;
    //}
    
    document.getElementById("AltUnAutoriz").value = obj.getAttribute('unAutoriz');
    
    document.getElementById("dadosLicita").value = obj.getAttribute('dados');
    
    document.getElementById("avisoArqsLicita").value = obj.getAttribute('avisoArqsLicita');
    
    document.getElementById("avisoArqsLicita_CL").value = obj.getAttribute('avisoArqsLicita_CL');
    
    var el = document.getElementById("EditaLicita");
    var licModalImpr = document.getElementById("licModalImpr");
    var licModalReceb = document.getElementById("licModalReceb");
    var licModalReab = document.getElementById("licModalReab");
    var licModalDesab = document.getElementById("licModalDesab");
    var licModalFecha = document.getElementById("licModalFecha");
    var licModalReabrir = document.getElementById("licModalReabrir");
    var licModalFaro = document.getElementById("faroModal");
    var licttModal_1 = document.getElementById("licttModal_1");
    var licttModal_2 = document.getElementById("licttModal_2");
    var relatsModal = document.getElementById("relatsModal");

    
    if (qual == "Aguardando"){
      document.getElementById("OpcLicitaTitulo").innerHTML = "Aguardando Nº Contratação / RC (SiiS)";
      el.style.display = "block";
      licModalImpr.style.display = "none";
      licModalReceb.style.display = "none";
      licModalReab.style.display = "none";
      licModalDesab.style.display = "block";
      licModalFecha.style.display = "none";
      licModalReabrir.style.display = "none";
      licModalFaro.style.display = "none";
      licttModal_1.style.display = "none";
      licttModal_2.style.display = "none";
      relatsModal.style.display = "none";
      avisoArqsLicita.style.display = "none";
      avisoArqsLicita_CL.style.display = "none";
      
    }
    
    if (qual == "Fechada"){
      document.getElementById("OpcLicitaTitulo").innerHTML = "Encerradas";
      el.style.display = "none";
      licModalImpr.style.display = "block";
      licModalReceb.style.display = "none";
      licModalReab.style.display = "none";
      licModalDesab.style.display = "none";
      licModalFecha.style.display = "none";
      licModalReabrir.style.display = "block";
      
      ////Privatização -> 
      if (obj.getAttribute("chkobras") == "False") {                                                    
          licModalFaro.style.display = "none";
      } else{
          licModalFaro.style.display = "block";
      }
      
      
      licttModal_1.style.display = "block";
      licttModal_2.style.display = "none";
      relatsModal.style.display = "block";
      avisoArqsLicita.style.display = "none";
      avisoArqsLicita_CL.style.display = "none";
    }
    
    if (qual == "Desativada"){
      document.getElementById("OpcLicitaTitulo").innerHTML = "Desativadas";
      el.style.display = "none";
      licModalImpr.style.display = "none";
      licModalReceb.style.display = "none";
      licModalReab.style.display = "block";
      licModalDesab.style.display = "none";
      licModalFecha.style.display = "none";
      licModalReabrir.style.display = "none";
      licModalFaro.style.display = "none";
      licttModal_1.style.display = "none";
      licttModal_2.style.display = "none";
      relatsModal.style.display = "none";
      avisoArqsLicita.style.display = "none";
      avisoArqsLicita_CL.style.display = "none";
    }
    
    if (qual == "SL"){
      document.getElementById("OpcLicitaTitulo").innerHTML = "Sem Fornecedores";
      el.style.display = "block";
      licModalImpr.style.display = "block";
      licModalReceb.style.display = "block";
      licModalReab.style.display = "none";
      licModalDesab.style.display = "block";
      licModalFecha.style.display = "none";
      licModalReabrir.style.display = "none";
      licModalFaro.style.display = "none";
      licttModal_1.style.display = "none";
      licttModal_2.style.display = "none";
      relatsModal.style.display = "none";
      avisoArqsLicita.style.display = "block";
      avisoArqsLicita_CL.style.display = "none";
    }
    
    if (qual == "CL"){
      document.getElementById("OpcLicitaTitulo").innerHTML = "Com Fornecedores";
      el.style.display = "block";
      licModalImpr.style.display = "block";
      licModalReceb.style.display = "block";
      licModalReab.style.display = "none";
      licModalDesab.style.display = "none";
      licModalFecha.style.display = "block";
      licModalReabrir.style.display = "none";
      licModalFaro.style.display = "none";
      licttModal_1.style.display = "block";
      licttModal_2.style.display = "block";
      relatsModal.style.display = "block";
      avisoArqsLicita.style.display = "none";
      avisoArqsLicita_CL.style.display = "block";
    }
    
    $("#modalOpcLicita").modal("show");
    
}


function TelaEditar(){
  window.open('sysorc_alt_licitacao.asp?selecionaLicitAlt='+frm_menu.lics.options[frm_menu.lics.options.selectedIndex].value,"","height=400,width=700");
  
  if (document.frm_menu.idlicit.value > 0){
    document.location = 'sysorc_principal.asp?Exibir=false&licita_atual='+document.frm_menu.idlicit.value;
  }
}

function RelatNOVO(tipo){
  dados = document.getElementById("dadosLicita").value;            
  window.open('sysorc_relatorio_Planilha.asp?tipo='+ tipo +'&Dados='+ dados.replace(/&/g, "") ,'_blank','');
  DivAguarde(false);
}


function DivAguarde(visivel){  
  var conteudo = document.getElementById("divAguarde");
  
  if (visivel){
    conteudo.style.display = "block";
  }
  else{
    conteudo.style.display = "none";
  }
}


function maxLengthTA(obj, limit) {
      //alert(limit +" - "+ vBtn +" - "+ obj.value.length);
      if (obj.value.length >= 50) {
          document.getElementById("btnReabrirLic").disabled = false;
      }else{
          document.getElementById("btnReabrirLic").disabled = true;
      }
  
  		if (obj.value.length >= limit) {
  			obj.value = obj.value.substring(0, limit-1);
  			alert("O campo suporta apenas 255 caracteres!");
  		}
}


function gerarArquivos(IdLic,rfp){
    var ps = createXMLHTTP();
     
    //nLic = document.getElementById("edNLicita").value;
    nLic = document.getElementById("numLicitaRecebArq").value;
    nRC = document.getElementById("numRCRecebArq").value;

    nomearq = nLic.replace(".","");
    nomearq = nomearq.replace("/","_");
    nomearq = nomearq.replace("-","");
    
    file = "Lic" + nomearq + "_RC" + nRC + ".SPO";
    
    ps.open("post", "Ajax/sysorc_gera_disco_salva_arqunico.asp?codlicitacao="+IdLic+"&rfp="+rfp, true); 

    ps.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    
    ps.onreadystatechange=function(){
          if (ps.readyState==4){
              //document.getElementById("arqs").innerHTML = ps.responseText;
              //alert(document.getElementById("File1").value);
              window.location = "ajax/sysorc_gera_disco_salva1.asp?DiskFile1=" + file;
              //setTimeout(() => {  window.location = "ajax/sysorc_gera_disco_salva1.asp?DiskFile1=" + document.getElementById("File2").value; }, 1000);
          }
    }

    ps.send(IdLic);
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

#divAguarde {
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


<body>

    <%Session("menu") = "Lic"%>
    <!--#include file="_menu.asp"-->
    

    <div id="divAguarde" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
        <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
          <tr>
            <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
            <td>&nbsp;<i>Aguarde...</i></td>
          </tr>
        </table>                            
    </div>


    <div style="background-color:#fff;width: 80%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            <table width="90%" align="center">
                <tr>
                    <td width="80%" align="left" style="font-size:20px; color: #fff;">
                        Contratações
                    </td>
                    
                    <td width="20%" align="right">
                        <a href="sysorc_cad_licitacao.asp" class="btn btn-outline-light btn-sm">&nbsp;&nbsp;Nova Contratação&nbsp;&nbsp;</a>
                    </td>
                    
                </tr>
            </table>
        </div>
        
        
        <div style="background-color:#fff;padding-left: 20px;padding-right: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
              
        
              <form action="sysorc_principal.asp" method="post" name="pesquisalicita">
                        
                    		<table width="100%" border="0">
                            <tr> 
                          			<td width="60%"> 
                          			   <table width="100%" border="0">
                                        <tr> 
                                      			<td width="10%">
                                                <b>Objeto:</b>
                                      			</td>
                                      			<td width="90%" colspan="3">
                                                <input type="text" class="form-control" name="Descricao" placeholder="Digite uma parte do objeto">
                                      			</td>
                                        </tr>
                                        
                                        <tr> 
                                      			<td width="10%" align="left">
                                      			    <b>Listar:</b>
                                      			</td>
                                      			<td width="15%" align="left">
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
                                      			
                                      			<td width="55%" align="center">
                                      			    <b>Estágio:</b> 
                                      			    <select name="tipolicita"> 
                                                    <option value="T">Todas</option>
                                                    <option value="A">Aguardando Nº Contratação / RC (SiiS)</option>
                                                    <option value="SL">Sem Fornecedores</option>
                                                    <option value="CL">Com Fornecedores</option>
                                                    <option value="E">Encerradas</option>
                                                    <option value="D">Desativadas</option>
                                                </select> 
                                      			      
                                      			</td>
                                      			<td align="right" width="20%">
                                                <button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                                      			</td>
                                        </tr>
                                  </table>
                          			</td>
                          			&nbsp;&nbsp;&nbsp;
                                    
                          			<td width="30%" style="padding-left: 20px;"> 
                          			   
                                       
                                       <!------------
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
                                   ----------------->
                          			</td>
                          			
                          			<td width="10%"> 
                          			   <table width="100%" border="0">
                                        <tr> 
                                      			<td>
                                                <select name="tipoPesqNum" style="height: 39px;width: 100%;">
                                                    <option value="NL">Nº Contratação</option>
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
                               limite = 10
                            else
                               limite = Request("limiteLICS") 
                            end if
                            
                            pesqnum = ""
                            if tipoPesqValor <> "" then
                               if tipoPesqNum = "NL" then
                                  pesqnum = " and numero like '%"& tipoPesqValor &"%'"
                               end if
                               if tipoPesqNum = "ID" then
                                  pesqnum = " and codorcamento like '%"& tipoPesqValor &"%'"
                               end if
                               if tipoPesqNum = "RC" then
                                  pesqnum = " and RC_SiiS like '%"& tipoPesqValor &"%'"
                               end if
                            end if
                            
                            SQL = "SELECT top "& limite &" * from ("
                            SQL = SQL & " Select lic.id, lic.numero, lic.RC_SiiS, lic.fechada,lic.titulo, un.nome as nomeun, lic.codunautoriz, (right(orc.datai0,2)+'/'+left(orc.datai0,4)) as datai0," 
                            SQL = SQL & " lic.mesanoproposta, lic.ObrasSEng, lic.codorcamento, isnull((select distinct replace(id_licitacao,id_licitacao,'s')"
                            SQL = SQL & " from sysorclicitante where id_licitacao=lic.id),'n') as temlic,"
                            SQL = SQL & " CASE WHEN lic.RC_SiiS is NULL THEN '0' ELSE '1' END as temnum, lic.Ativa,"
                            SQL = SQL & " IsNull(SGL.SituacaoGeral,'') as SG, IsNull(SGL.Situacao,'') as Situacao, IsNull(SGL.Tipo,'') as Tipo, IsNull(SGL.Motivo, '') as Motivo, IsNull(SGL.Modelo,'') as Modelo"
                            SQL = SQL & " from SysorcLicitacao lic"
                            SQL = SQL & " inner join orcamento orc ON lic.codorcamento=orc.codorcamento"
                            SQL = SQL & " left join unidadenegocio un ON orc.codadmin = un.codun"
                            SQL = SQL & " left join SGL_Dados SGL ON lic.RC_SiiS=SGL.RC"
                            
                            SQL = SQL & " where   (lic.coduncria="& session("CodUn") &" or lic.codunautoriz="& session("CodUn") &")"
                            
                            SQL = SQL & " ) LICS where numero=numero"
                            
                            if Descricao <> "" then
                               SQL = SQL & " and titulo like '%"& Descricao &"%'"
                            end if  
                            
                            SQL = SQL & pesqnum
                            
                            if ((Descricao <> "") or (pesqnum <> "")) then
                                tipolicita = "T"
                            end if
                            
                            if tipoLIC <> "" then
                                SQL = SQL & " and Tipo='"& tipoLIC &"'"
                            end if
                            
                            if modeloLIC <> "" then
                                SQL = SQL & " and Modelo='"& modeloLIC &"'"
                            end if
                            
                            if motivoLIC <> "" then
                                SQL = SQL & " and Motivo like '%"& motivoLIC &"%'"
                            end if
                            
                            if tipolicita <> "T" then 
                            
                                if tipolicita = "D" then
                                    'SQL = SQL & " and Ativa=0 and Situacao<>'Encerradas'" 
                                    SQL = SQL & " and Ativa=0"
                                end if
                                
                                if tipolicita = "A" then
                                    'SQL = SQL & " and RC_SiiS is null and Ativa=1 and Situacao<>'Encerradas'" 
                                    SQL = SQL & " and RC_SiiS is null and Ativa=1"
                                end if
                                
                                if tipolicita = "E" then
                                    'SQL = SQL & " and (fechada=1 or Situacao='Encerradas') and Ativa=1" 
                                    SQL = SQL & " and fechada=1 and Ativa=1"
                                end if
                                
                                if tipolicita = "SL" then
                                    'SQL = SQL & " and temlic = 'n' and Ativa=1 and not RC_SiiS is null and Situacao<>'Encerradas'" 
                                    SQL = SQL & " and temlic = 'n' and Ativa=1 and not RC_SiiS is null"
                                end if
                                
                                if tipolicita = "CL" then
                                    'SQL = SQL & " and temlic = 's' and Ativa=1 and not RC_SiiS is null and fechada=0 and Situacao<>'Encerradas'" 
                                    SQL = SQL & " and temlic = 's' and Ativa=1 and not RC_SiiS is null and fechada=0"
                                end if
                                
                            else
                                
                                'SQL = SQL & " and Ativa=1"
                                
                            end if
                               
                            'SQL = SQL & " order by Ativa desc, fechada, Situacao, temlic, temnum,  CAST(Substring(numero,PATINDEX('%/%', numero)+1,2) AS INT) DESC," 
                            SQL = SQL & " order by Ativa desc, fechada, temlic, temnum,  CAST(Substring(numero,PATINDEX('%/%', numero)+1,2) AS INT) DESC,"
                            SQL = SQL & " CAST(REPLACE(Substring(numero,1,PATINDEX('%/%', numero)-1),'.','') AS INT) DESC, codorcamento DESC"
                            
                            Set RS = CONN.Execute(SQL) 
                            'response.write(sql)
                       %>
                       
                       <table border="0" bordercolor="#000099" align="center" width="100%" class="table table-sm table-bordered table-hover">
                              <thead>
                                  <tr align="center" valign="middle" bgcolor="#000099" style="color: #fff;font-size:13px;"> 
                                      <td width="10%" align="center"> 
                                            <b>Nº Contratação</b>
                                      </td>
                                      
                                      <td width="8%" align="center"> 
                                            <b>Nº RC</b>
                                      </td>
                                      
                                      <td width="8%" align="center"> 
                                            <b>ID Planilha</b>
                                      </td>
                                      
                                      <!-------------
                                      <td width="2%" align="center">&nbsp;</td>
                                      --------------->
                                      
                                      <td width="74%" align="center"> 
                                            <b>Objeto</b>
                                      </td>
                                      
                                  </tr>
                              </thead>
                              
                              <% tit = "" %>
                              <%Do While (not RS.Eof)%>
                                  <%'if ((RS("fechada")) or (RS("Situacao")="Encerradas")) then%>
                                  <%if RS("fechada") then%>
                                  <%'if RS("fechada") then%>
                                      <% if InSTR(tit,"ENC") = 0 then%>
                                          <thead>
                                          <tr valign="middle" align="center" style="font-size:15px;background-color:#191; color: #fff;height: 30px;">
                                              <td colspan="5">
                                                  <b>Encerradas</b>
                                              </td>
                                          </tr>
                                          </thead>
                                          <% tit = tit + ",ENC" %>
                                      <% end if %>
                                      
                                  <%elseif RS("Ativa")=false then%>
                                      <%if InSTR(tit,"DES") = 0 then %>
                                          <thead>
                                          <tr valign="middle" align="center" style="font-size:15px;background-color:#9A0000; color: #fff;height: 30px;">
                                              <td colspan="5">
                                                  <b>Desativadas</b>
                                              </td>
                                          </tr>
                                          </thead>
                                          <% tit = tit + ",DES" %>
                                      <% end if %>
                                  <%elseif IsNull(RS("RC_SiiS")) then %>
                                      <% if InSTR(tit,"AGUARD") = 0 then %>
                                          <thead>
                                          <tr  valign="middle" align="center" style="font-size:15px;background-color:#E9962C; color: #fff;height: 30px;">
                                              <td colspan="5">
                                                  <b>Aguardando Nº Contratação / RC (SiiS)</b>
                                              </td>
                                          </tr>
                                          </thead>
                                          <% tit = tit + ",AGUARD" %>
                                      <% end if%>
                                  <%elseif RS("temlic") = "n" then%>
                                      <% if InSTR(tit,"SL") = 0 then %>
                                          <thead>
                                          <tr  valign="middle" align="center" style="font-size:15px;background-color:#727272; color: #fff;height: 30px;">
                                              <td colspan="5">
                                                  <b>Sem Fornecedores</b>
                                              </td>
                                          </tr>
                                          </thead>
                                          <% tit = tit + ",SL" %>
                                      <% end if %>
                                  <%elseif RS("temlic") = "s" then%>
                                      <% if InSTR(tit,"CL") = 0 then %>
                                          <thead>
                                          <tr  valign="middle" align="center" style="font-size:15px;background-color:#396da0; color: #fff;height: 30px;">
                                              <td colspan="5">
                                                  <b>Com Fornecedores</b>
                                              </td>
                                          </tr>
                                          </thead>
                                          <% tit = tit + ",CL" %>
                                      <% end if %>
                                  
                                  <%end if%>
                                  
                        
                                  <tr style="font-size:12px;cursor: hand;" numRCLicita="<%=RS("RC_SiiS")%>" idLicita="<%=RS("id")%>" numLicita="<%=RS("numero")%>" tipoSGLLicita="<%=RS("Tipo")%>" modeloSGLLicita="<%=RS("Modelo")%>" motivoSGLLicita="<%=RS("Motivo")%>" mesanoLicita="<%=RS("datai0")%>" mesanoProposta="<%=RS("mesanoproposta")%>" chkobras="<%=RS("ObrasSEng")%>" unAutoriz="<%=RS("codunautoriz")%>" dados="<% =Replace(RS("titulo"),chr(34),chr(147))&"@"&RS("datai0")&"@"&RS("codorcamento")&"@"&RS("numero")&"@"&RS("nomeun")&"@"&RS("id")&"@"&RS("mesanoproposta") %>"
                                  
                                  
                                      <%'if ((RS("fechada")) or (RS("Situacao")="Encerradas")) then%>
                                      <%if RS("fechada") then%>
                                          onclick='ShowModal("Fechada",this);'
                                      <%elseif RS("Ativa")=false then%>
                                          onclick='ShowModal("Desativada",this);'    
                                      <%elseif IsNull(RS("RC_SiiS")) then %>
                                          onclick='ShowModal("Aguardando",this);'
                                      <%elseif RS("temlic") = "n" then%>
                                          onclick='ShowModal("SL",this);'
                                      <%elseif RS("temlic") = "s" then%>  
                                          onclick='ShowModal("CL",this);'
                                      <%end if%>
                                  
                                  
                                  >
                                  
                                  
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
                                      
                               <!-------------       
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
                                 ----------------->     
                                      <td valign="middle">
                                          <%=RS("Titulo")%>
                                      </td>
                                  </tr>
                              <%
                              RS.MoveNext
                              Loop
                              
                              '-----RS.MoveFirst
                              %>
                       </table>
              </div>
              
              
        </div>
        
    </div>





<div id="arqs">
</div>


<%
Set RsUN = Server.CreateObject("ADODB.Recordset")
Set RsUN = Conn.Execute("select codun,codigo as Nome from unidadenegocio where codun IN (select codun from usuario where codgrupousuario=3) order by codigo")
%>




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
                        <td align="left" width="15%"><b>Nº Contratação</b></td>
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
                        <td align="left"><b>Mês/Ano Contratação</b></td>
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
                                    <button class="btn btn-dark dropdown-toggle" style="height: 45px; width: 250px !important;font-size:17px;" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
                                        C O N T R A T A Ç Ã O
                                    </button>
                                    <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                                        
                                                <div id="licModalImpr">
                                                    <li><a class="dropdown-item" href="javascript:DivAguarde(true);RelatNOVO('CP');"><img src="img/pdf.png"> &nbsp; Impressão Planilha COM PREÇOS</a></li>
                                                    <li><a class="dropdown-item" href="javascript:DivAguarde(true);RelatNOVO('SP');"><img src="img/pdf.png"> &nbsp; Impressão Planilha SEM PREÇOS</a></li>
                                                </div>
                                                
                                                <div id="EditaLicita">
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:fechaOpcoes();document.getElementById('EdicaoLicita').style.display = 'block';document.getElementById('AltUnAutorizText').value = document.getElementById('AltUnAutoriz').options[document.getElementById('AltUnAutoriz').selectedIndex].text;"><img src="img/editar.png" width="17px"> &nbsp; Editar Dados da Contratação</a></li>
                                                </div>
                                                
                                                <div id="licModalReceb">
                                                    <li><a class="dropdown-item" href="javascript:gerarArquivos(document.getElementById('edidLicita').value,'N');"><img src="img/down.png" width="17px"> &nbsp; Download Arquivo para Contratação (*.spo)</a></li>
                                                    
                                                    <li><a class="dropdown-item" href="javascript:gerarArquivos(document.getElementById('edidLicita').value,'S');"><img src="img/down.png" width="17px"> &nbsp; Download Arquivo para Contratação (*.spo) - RFP</a></li>
                                                    
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:fechaOpcoes();document.getElementById('RecebArqLicita').style.display = 'block';"><img src="img/up.png" width="17px"> &nbsp; Recebimento de Arquivo (*.ret)</a></li>
                                                    <!--
                                                    <div class="dropdown-divider"></div>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:fechaOpcoes();document.getElementById('RecebArqsLicita').style.display = 'block';"><img src="img/up.png" width="17px"> &nbsp; Recebimento de Arquivos (*.lic e *.orc)</a></li>
                                                    -->
                                                </div>
                                                
                                                <div id="licModalFecha">
                                                    <div class="dropdown-divider"></div>
                                                    <li><a class="dropdown-item" href="#" onClick='listaLicitt_exec(document.getElementById("edidLicita").value, "verifFechaLicit", "", this.innerHTML);'><img src="img/siis.png" width="25px"> &nbsp; Fechar a Contratação</a></li>
                                                </div>
                                                
                                                <div id="licModalDesab">
                                                    <div class="dropdown-divider"></div>
                                                    <li><a class="dropdown-item" href="#" onclick='$("#DesabLicita").modal("show");'>Desativar a Contratação</a></li>
                                                </div>
                                                
                                                <div id="licModalReab">
                                                    
                                                    <li><a class="dropdown-item" href="#" onclick='$("#ReativLicita").modal("show");'>Reativar a Contratação</a></li>
                                                </div>
                                                
                                                <div id="licModalReabrir">
                                                    <div class="dropdown-divider"></div>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:fechaOpcoes();document.getElementById('ReabreLicita').style.display = 'block';">Reabrir a Contratação</a></li>
                                                </div>
                                        
                                    </ul>
                              </div>
                          </td>
                          
                          <td align="center" width="26%">
                              <div class="dropdown">
                                    <button class="btn btn-dark btn-lg btn-block dropdown-toggle" style="height: 45px; width: 250px !important;font-size:17px;" type="button" id="dropdownMenuButton2" data-bs-toggle="dropdown" aria-expanded="false">
                                        F O R N E C E D O R E S
                                    </button>
                                    <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                                        
                                                <div id="licttModal_1">
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'planlicit', 'sysorc_relatorio_planlicit.asp', this.innerHTML);"><img src="img/pdf.png"> &nbsp; Impressão Planilha Fornecedor</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'relat', 'sysorc_exporta_licitante4.asp', this.innerHTML);"><img src="img/excel.png" width="17px"> &nbsp; Exportação Planilha Fornecedor</a></li>
                                                    <!--<li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'xls', 'sysorc_exportalic_XLS.asp', this.innerHTML);"><img src="img/excel.png" width="17px"> &nbsp; Exportação Planilha Fornecedor</a></li>-->
                                                </div>
                                                
                                                <div id="licttModal_2">
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'mudaStatusLicit', '', this.innerHTML);"><img src="img/muda.png" width="17px"> &nbsp; Mudança de Status de Fornecedor</a></li>
                                                    <div class="dropdown-divider"></div>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: listaLicitt_exec(document.getElementById('edidLicita').value, 'exclicit','', this.innerHTML);"><img src="img/excluir2.png" width="17px"> &nbsp; Exclusão de Fornecedor</a></li>
                                                </div>
                                        
                                    </ul>
                              </div>
                          </td>
                          
                          <td align="center" width="25%">
                              <div class="dropdown">
                                    <button class="btn btn-dark btn-lg btn-block dropdown-toggle" style="height: 45px; width: 250px !important;font-size:17px;" type="button" id="dropdownMenuButton2" data-bs-toggle="dropdown" aria-expanded="false">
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
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:window.open('sysorc_relatorio_16_01.asp?codlicitacao='+document.getElementById('edidLicita').value)">Geral - Sabesp x Fornecedores</a></li>
                                                    <li><a class="dropdown-item" href="#" onclick="javascript:window.open('sysorc_relatorio_10_01.asp?codlicitacao='+document.getElementById('edidLicita').value)">Limite Inexequível</a></li>
                                                </div>
                                                
                                                <li><a class="dropdown-item" href="#" onclick="javascript:fechaOpcoes();exibeLog(document.getElementById('edidLicita').value);document.getElementById('LogLicita').style.display = 'block';">LOG da Contratação</a></li>
                                                
                                                <div id="faroModal">
                                                    <li><a class="dropdown-item" href="#" onclick="javascript: window.open('sysorc_exporta_faro.asp?CodLicitacao='+document.getElementById('edidLicita').value);"><img src="img/excel.png" width="17px"> &nbsp; Exportação Planilha FARO</a></li>
                                                </div>
                                                
                                    </ul>
                              </div>
                          </td>
                          <td align="center" width="12%">
                                &nbsp;
                          </td>
                    </tr>
                     
                </table>
                
            </div>
            
            
            
            <div id="EdicaoLicita">
                
                <form class="row g-3" method="post" action="sysorc_alt_licitacao_sql.asp" name="fdadoslicita" id="fdadoslicita">
                    <input type="hidden" id="idLicitaEdicao" name="idLicitaEdicao">
                    <table width="100%" cellpadding="10">
                        <tr style="background-color:#396da0;color : fff">
                            <td colspan="6">
                                <b><img src="img/editar.png" width="17px"> &nbsp; Editar Dados da Contratação</b>
                            </td>
                        </tr>
                        <tr>
                            <td width="20%" align="left"><label><b>Número da Contratação</b></label><input type="text" id="edNLicita" name="edNLicita" value="" class="form-control" minlength="13"  placeholder="___.___/__-__" data-slots="_"></td>
                            <td width="15%" align="left"><b>Número da RC (SiiS)</b><input type="text" id="edNRC" name="edNRC" class="form-control" id="edNRC" placeholder="0000000000" maxlength="10" onkeypress="return event.charCode >= 48 && event.charCode <= 57"></td>
                            <td width="15%" align="left"><b>Mês/Ano Proposta</b><input type="text" id="edProposta" name="edProposta" class="form-control" placeholder="__/____" data-slots="_"></td>
                            <td width="20%" align="left">
                            
                            
                                <b>Plan. Fornec.</b>
                                <input type="hidden" name="IDPlanFornec" id="IDPlanFornec">
                                <select name="PlanFornec" id="PlanFornec" style="width: 130px; height:2.4em;" onchange="document.getElementById('IDPlanFornec').value = this.options[this.selectedIndex].text;">
                                    <option value="0">Nenhuma</option>
                                  <%While Not RsUN.eof%>
                                    <option value="<%=RsUN("CodUN")%>"><%=RsUN("Nome")%></option>
                                  <%  
                                	RsUN.MoveNext
                                	Wend
                                	%>
                                </select>
                            
                            
                            <!----------------
                                <b>Obras e Serv. de Engenharia</b> &nbsp; <img src="img/Interrog.png" width="15px"  class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Com esta opção marcada (em azul) as licitantes deverão informar o custo (sem bdi), bdi, fonte e data-base dos valores.">
                                
                                <div class="col-2">
                                     <div class="form-check form-switch">
                                          <input class="form-check-input" class="obras" type="checkbox" name="checkobras" id="checkobras">
                                     </div>
                                </div>
                            ------------------>
                                              
                            </td>
                            <td width="15%" align="left">
                                <b>Unid. Autorizada</b>
                                <input type="hidden" name="AltUnAutorizText" id="AltUnAutorizText">
                                <select name="AltUnAutoriz" id="AltUnAutoriz" unAutorizAtual=""  style="width: 130px; height:2.4em;" onchange="document.getElementById('AltUnAutorizText').value = this.options[this.selectedIndex].text;">
                                    <option value="0">Nenhuma</option>
                                  <%While Not RsUN.eof%>
                                    <option value="<%=RsUN("CodUN")%>"><%=RsUN("Nome")%></option>
                                  <%  
                                	RsUN.MoveNext
                                	Wend
                                	%>
                                </select>
                            </td>
                            <td width="15%" align="center">
                                <button type="submit" class="btn btn-success" onclick='document.getElementById("edNLicita").value = document.getElementById("edNLicita").value.replace(/_/g,"0");'>Atualizar</button>
                            </td>
                        </tr>
                    </table>
                </form>
                
            </div>
            
            
            
            <div id="ReabreLicita">
                
                <form class="row g-3" method="post" action="sysorc_reabrir_licitacao.asp" name="" id="">
                    <input type="hidden" id="idLicitaReabre" name="idLicitaReabre">
                    <table width="100%" cellpadding="10">
                        <tr style="background-color:#396da0;color : fff">
                            <td>
                                <b>Reabertura da Contratação</b>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <table border="0" width="100%">
                                    <tr align="left" bgcolor="#ffbbbb">
                                        <td>
                                            <b>Atenção:</b><br>
                                            Quando o desbloqueio de contratação for para alteração de preços unitários "vencedores", deve-se lembrar que:<br>
                                            1) Se a RC (SiiS) já sofreu algum tipo de alteração manual, pode não ser possível a atualização dos valores;<br>
                                            2) Para RCs que já possuem contrato no SiiS, os novos valores só serão alterados na RC. O contrato deverá ser refeito.
                                            <br>
                                        </td>
                                    </tr>
                                    <tr align="center">
                                        <td><br>
                                            <b>Descreva o motivo para a reabertura desta contratação (Mínimo de 50 caracteres):</b>
                                            <textarea rows="2" cols="130" name="MotivoReabreLic" wrap="PHYSICAL" onKeyUp="javascript:maxLengthTA(this,255)"></textarea>
                                        </td>
                                    </tr>
                                    <tr><td>&nbsp;</td></tr>
                                    <tr>
                                        <td align="right">
                                            <button type="submit" id="btnReabrirLic" class="btn btn-success" disabled>Reabrir</button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                            <button type="button" class="btn btn-secondary" onclick='$("#modalOpcLicita").modal("hide");'>Cancelar</button>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </form>
                
            </div>
            
            
            
            
            
            <div id="RecebArqsLicita">
                
                <form name="fRecebeArqs" method="post" action="sysorc_rece_disco_salva.asp">
                    <input type="hidden" id="idLicitaRecebArqs" name="idLicitaRecebArqs">
                    <input type="hidden" id="numLicitaRecebArqs" name="numLicitaRecebArqs">
                    
                    <table width="100%" border="1" cellpadding="10">
                        <tr style="background-color:#396da0;color : fff">
                            <td>
                                <b><img src="img/up.png" width="17px"> &nbsp; Recebimento de Arquivos (Selecione os dois arquivos)</b>
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                                <input type="file" NAME="retorno" id="retorno" accept=".lic,.orc" class="form-control-file form-control-sm" multiple onchange="readFiles(document.getElementById('retorno').files);">
                            </td>
                        </tr>
                        <tr>
                            <td width="100%" align="center">
                                <div id="btArqsRetorno">
                                    <button type="submit" class="btn btn-success">Receber</button>
                                </div>
                            </td>
                        </tr>
                    </table>
                    
                    <div id="campoArqsRetorno">
                        <input type="textarea" NAME="retornoLIC" id="retornoLIC">
                        <input type="textarea" NAME="retornoORC" id="retornoORC">
                    </div>
                    
                    
                </form>
                
            </div>
            
            
            
            <div id="RecebArqLicita">
                
                <form name="fRecebeArq" method="post" action="sysorc_rece_disco_salva_arqunico.asp">
                    <input type="hidden" id="idLicitaRecebArq" name="idLicitaRecebArq">
                    <input type="hidden" id="numLicitaRecebArq" name="numLicitaRecebArq">  
                    <input type="hidden" id="numRCRecebArq" name="numRCRecebArq">
                    
                    <table width="100%" border="1" cellpadding="10">
                        <tr style="background-color:#396da0;color : fff">
                            <td>
                                <b><img src="img/up.png" width="17px"> &nbsp; Recebimento de Arquivo</b>
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                                <input type="file" NAME="retorno2" id="retorno2" accept=".ret" class="form-control-file form-control-sm" onchange="readFile(document.getElementById('retorno2').files[0],'RET');">
                            </td>
                        </tr>
                        <tr>
                            <td width="100%" align="center">
                                <div id="btArqRetorno">
                                    <button type="submit" class="btn btn-success">Receber</button>
                                </div>
                            </td>
                        </tr>
                    </table>
                    
                    <div id="campoArqRetorno">
                        <input type="text" NAME="retornoRET" id="retornoRET">
                    </div>
                    
                </form>
                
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
                                <b>Log da Contratação</b>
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
                    Ao gerar os arquivos "Planilha com preços", "Planilha sem preços" e "*.spo", encaminhe-os para área de contratações e aguarde o arquivo de retorno (*.ret) dos fornecedores.
                </div>
            </div>
            
            <div id="avisoArqsLicita_CL">
                <div class="alert alert-warning" role="alert">
                     Com os arquivos dos fornecedores carregados, avalie os relatórios SPO e defina o "vencedor" através da opção "Mudança de Status de Fornecedor".
                </div>
            </div>
            
            <div id="msgRetorno" align="center">
                <h4 style="color : #f00" id="msgRetornoTexto"></h4>
            </div>
            
            <script>
                var car = document.getElementById("campoArqsRetorno");
                var car2 = document.getElementById("campoArqRetorno");
                var mar = document.getElementById("msgRetorno");
                var bar = document.getElementById("btArqsRetorno");
                var bar2 = document.getElementById("btArqRetorno");
                
                car.style.display = "none";
                car2.style.display = "none";
                mar.style.display = "none";
                bar.style.display = "none";
                bar2.style.display = "none";
            </script>  
            
      </div>

    </div>
  </div>
  
  
  
  
    <!-- Modal -Fechar Licitação-->
<div class="modal fade" id="FecharLicita" tabindex="-1" role="dialog" aria-labelledby="FecharLicita" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content" style="box-shadow: 0 0 0 5px red;border: none;">
      <div class="modal-header">
        <h5 class="modal-title" id="FecharLicitaLabel">Fechamento da Contratação</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#FecharLicita").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetFechar">
            <h5><b>Deseja realmente fechar a contratação?</b></h5>  <br>
            O fornecedor vencedor selecionado é:<br>
            <div id="FechaLicitaVenc"></div> <br>
            
            Valor Total: 
            <div id="FechaLicitaValor"></div>
      </div>
      <div class="modal-footer">
          <div class="alert alert-warning" role="alert">
              Ao fechar a contratação, avise o responsável pelo cadastramento da RC. Deve ser verificado se o campo "Atualizado SPO" está marcado na RC, caso não esteja, entre em contato com o departamento CSM.
          </div>
          <button type="button" class="btn btn-danger" onClick='window.location.replace("sysorc_fecha_licitacao_salva.asp?codlicitacao="+document.getElementById("edidLicita").value+"&lic="+document.getElementById("FechaLicitaVenc").innerHTML+"&valor="+document.getElementById("FechaLicitaValor").innerHTML);$("#FecharLicita").modal("hide");'>Fechar a Contratação</button>
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#FecharLicita").modal("hide");'>Cancelar</button>
      </div>
    </div>
  </div>
</div>




    <!-- Modal -Desabilitar Licitação-->
<div class="modal fade" id="DesabLicita" tabindex="-1" role="dialog" aria-labelledby="DesabLicita" aria-hidden="true">
  <div class="modal-dialog modal-sm" role="document">
    <div class="modal-content" style="box-shadow: 0 0 0 5px red;border: none;">
      <div class="modal-header">
        <h5 class="modal-title" id="DesabLicitaLabel">Desativação da Contratação</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#DesabLicita").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetDesativar">
            Deseja realmente desativar a contratação?
      </div>
      <div class="modal-footer">
          <button type="button" class="btn btn-danger" onClick='window.location.replace("sysorc_desabilita_licitacao.asp?codlicitacao="+document.getElementById("edidLicita").value);$("#DesabLicita").modal("hide");'>Desativar</button>
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#DesabLicita").modal("hide");'>Cancelar</button>
      </div>
    </div>
  </div>
</div>



    <!-- Modal -Reabilitar Licitação-->
<div class="modal fade" id="ReativLicita" tabindex="-1" role="dialog" aria-labelledby="ReativLicita" aria-hidden="true">
  <div class="modal-dialog modal-sm" role="document">
    <div class="modal-content" style="box-shadow: 0 0 0 5px red;border: none;">
      <div class="modal-header">
        <h5 class="modal-title" id="ReativLicitaLabel">Reativação da Contratação</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#ReativLicita").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetReativar">
            Deseja realmente reativar a contratação?
      </div>
      <div class="modal-footer">
          <button type="button" class="btn btn-danger" onClick='window.location.replace("sysorc_reabilita_licitacao.asp?codlicitacao="+document.getElementById("edidLicita").value);$("#ReativLicita").modal("hide");'>Reativar</button>
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#ReativLicita").modal("hide");'>Cancelar</button>
      </div>
    </div>
  </div>
</div>
  
  
  
  
  
 
 
  <!-- Modal -Excluir Licitante-->
<div class="modal fade" id="Excluir" tabindex="-1" role="dialog" aria-labelledby="Excluir" aria-hidden="true">
  <div class="modal-dialog modal-sm" role="document">
    <div class="modal-content" style="box-shadow: 0 0 0 5px red;border: none;">
      <div class="modal-header">
        <h5 class="modal-title" id="ExcluirLabel">Exclusão de Fornecedor</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#Excluir").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetExcItens">
            Deseja realmente excluir o fornecedor?
      </div>
      <div class="modal-footer">
          <button type="button" class="btn btn-danger" onClick='excluirLicitt(document.getElementById("CodLicitante").value);$("#Excluir").modal("hide");setTimeout(function(){ location.reload(); }, 500);'>Excluir</button>
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#Excluir").modal("hide");'>Cancelar</button>
      </div>
    </div>
  </div>
</div>




<script>
    //$(window).on('load',function(){
    //    $("#msg").modal("show");
    //});

</script>

  
  
  
  
  <!--DESCARREGA DIV's--------------------------------->
  <script>
      var da = document.getElementById("divAguarde");
      da.style.display = "none";
      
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
