<%'Response.Buffer = false%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000

'Response.AddHeader "Content-Type", "text/html;charset=UTF-8"
Response.CharSet = "ISO-8859-1"
Response.CodePage = 28591

Session.LCID = 1046


'Carga de variáveis que serão utilizadas no programa
Controle			 = Request("Controle") 
ControleFrente	= Request("ControleFrente") 
'i0Orc = Session("i0Orc") 
CodOrcamento		= Request("CodOrcamento") 
CodFrente		= Request("CodFrente") 
CodUN			= Session("codUN") 
modo				= Request("modo") 

%>

<html>
<head>

<META HTTP-EQUIV="Pragma" CONTENT="no-cache">
<META HTTP-EQUIV="Expires" CONTENT="-1">

<title>Planilha de orçamento</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>


<style>
a#l1:link {font-family:Verdana, Arial, Helvetica, sans-serif; color:#0000FF;font-size:11px;text-decoration:underline}
a#l1:active {font-family:Verdana, Arial, Helvetica, sans-serif; color:#0000FF;font-size:11px;text-decoration:underline}
a#l1:visited {font-family:Verdana, Arial, Helvetica, sans-serif; color:#0000FF;font-size:11px;text-decoration:underline}
a#l1:hover {font-family:Verdana, Arial, Helvetica, sans-serif; color:#000099;font-size:11px;text-decoration:underline}

.selectWrapper{
  border-radius:4px;
  display:inline-block;
  overflow:hidden;
  background:#cccccc;
  border:1px solid #cccccc;
}

.selectBox{
  border:0px;
  outline:none;
}


#divAguarde {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 50%; 
        top: 60%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000; /* Faz com que fique sobre todos os elementos da página */
}

#Calculando {
top:30%;
right:50%;
outline: none;
overflow:hidden;
}

#Carregando {
z-index: 2001;
}

</style>

<%

if request("comtotais") = "" then comtotais=0 else comtotais=request("comtotais") end if

response.write(" <script>comTotais = "& comtotais &";</script> ")

%>


<script type="text/javascript" defer>

//Não permite usar o "voltar" do browser
window.history.forward(1);

<!--#include file="include/EstaVazio.js"-->
<!--#include file="include/Trim.js"-->
<!--#include file="Ajax/ajax.js"-->
<!--#include file="Ajax/insRow.js"-->
<!--#include file="Ajax/funcoes.js"-->

var servs=[];
servAtual=0;
is_codfrente=0;
is_codorcamento=0;
is_codun=0;          
is_linha=0;

PosX=0
PosY=0

is_i0=0;


//---------------------------------------------------------------------------------------------------

function readFile(file,codorc) {
      // Check if the file is an image.
      const reader = new FileReader();
      
      //document.getElementById("retornoARQ").value = "";
      
      reader.addEventListener('load', (event) => {
            //document.getElementById("retornoARQ").value = event.target.result;
            //document.getElementById("convARQ").submit();
            
            janelaImportXLS(true);
            $.post("import_proj.asp", { retornoARQ: event.target.result, CodOrcamento: codorc })
            location.reload();
      });
      
      reader.readAsBinaryString(file);
}


//---------------------------------------------------------------------------------------------------

jQuery(document).ready(function () {

    jQuery('[data-toggle="tooltip"]').tooltip();
    
    //**********************************************
    
    $("[data-toggle=popover]").popover();
    
    
    $('.alert').alert();
    
    //**********************************************
    
    $.ajaxSetup({ cache: false });
    
    //**********************************************
    
    
            $('.popQuant').mouseenter(function() {
                if (document.getElementById("exibirInfo").checked == true){
                      var e = $(this);
                      
                      $.get('ajax/info.asp?tipo=quant&codorcamento=<%=codorcamento%>&codfrente='+e.attr('popItem'), function(resultado){  }, 'html')
                          .done(function(resultado) {
                              resposta = resultado;
                              //alert(resposta);
                              
                              if (resposta == "") { resposta = "Sem Informação";}
                              
                              $(e).popover({
                                  html: true,
                                          content: function() {
                                            return resposta;
                                          }
                               });
                              $(e).popover('show');
                          })
                          .fail(function() { 
                              $(e).popover({
                                          html: true,
                                          content: function() {
                                            return 'Sem Informação';
                                          }
                              });
                              $(e).popover('show'); 
                          });
              }
              });
              
              //**********************************************
            
            $('.popGM').mouseenter(function() {
                if (document.getElementById("exibirInfo").checked == true){
                      var e = $(this);
                      //cache: false 
                      $.get('ajax/info.asp?tipo=GM&codorcamento=<%=codorcamento%>&codfrente='+e.attr('popItem'), function(resultado){  }, 'html')
                          .done(function(resultado) {
                              resposta = resultado;
                              $(e).popover({
                                  html: true,
                                          content: function() {
                                            return resposta;
                                          }
                               });
                              $(e).popover('show');
                          })
                          .fail(function() { 
                              $(e).popover({
                                          html: true,
                                          content: function() {
                                            return 'Sem Informação';
                                          }
                              });
                              $(e).popover('show'); 
                          });
              }
              });
      
      
      
      
      //**********************************************
      
      $('.popQuant').mouseleave(function() {
          $(this).popover('hide');
      });
      
      //**********************************************
      
      $('.popGM').mouseleave(function() {
          $(this).popover('hide');
      });
      
      //**********************************************
      
      $('.PlanB').mouseenter(function() {
          $('.popQuant').popover('hide');
      });
      
      //**********************************************
      
      window.defaultStatus="";
  
});


//---------------------------------------------------------------------------------------------------
      
$(window).on("load", function(){
    var locModal = document.getElementById("Carregando");
    var conteudo = document.getElementById("div1");
    var totais = document.getElementById("divTotais");
    var pagAtual = window.location.href;
    
    msgMover = document.getElementById("msgMover");
    msgMoverErro = document.getElementById("msgMoverErro");

    msgMover.style.display = "none";
    msgMoverErro.style.display = "none";
    
    conteudo.style.display = "none";
    totais.style.display = "none";
    
    //PDiv(null,false);
    //PDiv3(null,false);
    PDiv(false);
    PDiv2(false);
    PDiv3(false);
    PDivGM(false);
    PDivPS(false);
    locModal.style.display = "none";
    //$("#Carregando").modal("hide");  
    
    if (pagAtual.match(/&ni=/)){
		    //pagAtual = pagAtual.substring(0,pagAtual.length-9);
		    window.location.replace(pagAtual + "#" + pagAtual.substring(pagAtual.length-8,pagAtual.length));
		    //window.location.replace( pagAtual.replace("&ni=","#") );
	  }
});

//$("#Carregando").modal("show");

//-------------------------------------------------------


var dragged;

/* events fired on the draggable target */
document.addEventListener("drag", function(event) {

}, false);

document.addEventListener("dragstart", function(event) {
  // store a ref. on the dragged elem
  dragged = event.target;
  // make it half transparent
  event.target.style.opacity = .5;
}, false);

document.addEventListener("dragend", function(event) {
  // reset the transparency
  event.target.style.opacity = "";
}, false);

/* events fired on the drop targets */
document.addEventListener("dragover", function(event) {
  // prevent default to allow drop
  event.preventDefault();
}, false);

document.addEventListener("dragenter", function(event) {
  // highlight potential drop target when the draggable element enters it
  
  if ((event.target.parentNode.className == "dropzone") && (dragged.getAttribute("valor") != event.target.parentNode.getAttribute("valor"))) {
    //event.target.style.backgroundColor = "purple";
    
    if (document.getElementById("moverItenscb").checked == true){
        event.target.parentNode.style.borderBottomColor = "coral";
        event.target.parentNode.style.borderBottomWidth = "3px"
        //alert(dragged.id+" - "+event.target.id); 
    }
  }

}, false);

document.addEventListener("dragleave", function(event) {
  // reset background of potential drop target when the draggable element leaves it
  if (event.target.parentNode.className == "dropzone") {
    //event.target.style.background = "";
    event.target.parentNode.style.borderBottomColor = "black";
    event.target.parentNode.style.borderBottomWidth = "1px"
  }

}, false);

document.addEventListener("drop", function(event) {
  // prevent default action (open as link for some elements)
  event.preventDefault();
  // move dragged elem to the selected drop target
  
  msgMover = document.getElementById("msgMover");
 	msgMover.style.display = "none";
  
  if (event.target.parentNode.className == "dropzone") {
      
 	    
 	    event.target.parentNode.style.borderBottomColor = "black";
      event.target.parentNode.style.borderBottomWidth = "1px"
 	    
    //alert(dragged.id+" - "+event.target.id);  
    //event.target.style.background = "";
    //dragged.parentNode.removeChild( dragged );
    //event.target.appendChild( dragged );
  }
}, false);


//-------------------------------------------------------



//---------------------------------------------------------------------------------------------------

function MontaLink2(serv,nivel,i0,linha,codorcamento,codfrente,LC116,NBS){
       //alert(LC116+" - "+NBS);
  if (serv == "")   
     {
     document.all.divMenu.innerHTML = "<table class='table table-sm table-borderless table-hover' width=\"100%\"><tr tipo=\"M\"><td align=\"center\" style=\"cursor: hand;\" onclick=\"javascript:findPosX(this);findPosY(this,2);PesqServ(" + codorcamento + ",'" + codfrente +"','','');\">Banco</td></tr><tr tipo=\"M\"><td align=\"center\" style=\"cursor: hand\" onclick=\"javascript:findPosX(this);findPosY(this,2);preenchecombonivel('"+ serv + "','" + nivel + "'," + i0 + "," + linha + "," + codorcamento + ",'" + codfrente +"','E','nada','',null);\">Especial</td></tr><tr tipo=\"M\"><td align=\"center\" style=\"cursor: hand\" onclick=\"javascript:PDiv3(false);\">Cancelar</td></tr></table>";
    }
  else
     {                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
     document.all.divMenu.innerHTML = "<table class='table table-sm table-borderless table-hover' width=\"100%\"><tr tipo=\"M\"><td align=\"center\" style=\"cursor: hand;\" onclick=\"javascript:findPosX(this);findPosY(this,2);preenchecombonivel('"+ serv + "','" + nivel + "'," + i0 + "," + linha + "," + codorcamento + ",'" + codfrente +"','B','nada','',null,'" + LC116 +"','" + NBS +"');\">Banco</td></tr><tr tipo=\"M\"><td align=\"center\" style=\"cursor: hand\" onclick=\"javascript:findPosX(this);findPosY(this,2);preenchecombonivel('"+ serv + "','" + nivel + "'," + i0 + "," + linha + "," + codorcamento + ",'" + codfrente +"','E','nada',null,null,'" + LC116 +"','" + NBS +"');\">Especial</td></tr><tr tipo=\"M\"><td align=\"center\" style=\"cursor: hand\" onclick=\"javascript:PDiv3(false);\">Cancelar</td></tr></table>";
     } 
     
  PDiv3(true);

}
  
//-------------------------------------------------------

function insereServs(codfrente,codorcamento,codun,linha,tipo,nivel,GM,LC116,NBS){
      //alert(LC116+" - "+NBS);
  servAtual=0;
  servs=[];
  descrs=[];
  unids=[];
  quant=0;
                   //alert(codfrente);                                 
  //se Banco = 9, Especial = 6
  //if (tipo == "B"){ quant=9; } else { quant=6; }
  
  quant=8;
                 
  for(i=0;i<document.getElementById('servs').rows.length;i++){
      //alert(document.getElementById('servs').rows[i].cells[4].innerHTML);
      //if (document.getElementById("is_"+document.getElementById('servs').rows[i].cells[0].innerHTML.substring(0,quant)).checked == true){
      //alert(document.getElementById('servs').rows[i].cells[0].codservcomp.substring(0,quant));
      //if (document.getElementById("is_"+document.getElementById('servs').rows[i].cells[0].codservcomp.substring(0,quant)).checked == true){
      //    servs[servs.length] = document.getElementById('servs').rows[i].cells[0].codservcomp;
      //    descrs[descrs.length] = document.getElementById('servs').rows[i].cells[1].innerHTML;
      //}
      
      codservcomp = document.getElementById('servs').rows[i].cells[0].getAttribute('codservcomp');
      //alert(codservcomp);
      
      //if (document.getElementById("is_"+codservcomp.substring(0,quant)).checked == true){
      if (document.getElementById("is_"+codservcomp).checked == true){
          servs[servs.length] = codservcomp;
          descrs[descrs.length] = document.getElementById('servs').rows[i].cells[1].innerHTML.trim();
          unids[unids.length] = document.getElementById('servs').rows[i].cells[0].getAttribute('unm');
      }
  }
  //alert("teste");
  is_codfrente=codfrente;
  is_codorcamento=codorcamento;
  is_codun=codun;          
  is_linha=linha;
  is_tipo=tipo;
  is_nivel=nivel;
  
  insRows(GM,LC116,NBS);
  
  
  //PDiv(null, false);
  PDiv(false);
}      

//-------------------------------------------------------    

function atualizaGM(linha,descr,cod,codfrente,codorcamento){
    //alert(codorcamento);
    if (codfrente.substring(2,8) == "000000"){
    		if (confirm ("Esta ação irá alterar todos os subgrupos desta Frente. Alterar mesmo assim?"))
    	     {
    	       //Está no arquivo insrow.js
             AtualizaGM(linha,descr,cod,codfrente,codorcamento);
           }
    }
    else if ((codfrente.substring(4,8) == "0000") && (codfrente.substring(2,8) != "000000")){
    		if (confirm ("Esta ação irá alterar todos os subgrupos deste Grupo. Alterar mesmo assim?"))
    	     {
    	       //Está no arquivo insrow.js
             AtualizaGM(linha,descr,cod,codfrente,codorcamento);
           }
    }
    else{
        AtualizaGM(linha,descr,cod,codfrente,codorcamento);
    }  			
    
    PDivGM(false);
}


//-------------------------------------------------------

function SelecQuant(campo){
  if (campo.tipo == "S"){
      	document.getElementById(eval(campo.idlinha)).focus();
      	document.getElementById(eval(campo.idlinha)).select();
  }
}

//-------------------------------------------------------

function SelecLinha(campo){   
  
	if ((campo.tipo == "S") || (campo.tipo == "GM") || (campo.tipo == "PS"))
	{
	campo.style.background = "#DCDCDC";
	}
	
  if (campo.tipo == "M")
	{
	campo.style.background = "#DCDCDC";
  campo.style.fontWeight = "bold";
	}
}

//-------------------------------------------------------

function UnSelecLinha(campo){
	if ((campo.tipo == "S") || (campo.tipo == "GM") || (campo.tipo == "PS"))
	{
		campo.style.background = "#FFFFFF";
	}
  if (campo.tipo == "M")
	{
	campo.style.background = "#FFFFFF";
  campo.style.fontWeight = "normal";
	}
}

//-------------------------------------------------------

function SelecLinhaSG(campo){
  
	campo.style.background = "#DCDCDC";

}

//-------------------------------------------------------

function UnSelecLinhaSG(campo, origem){
	if (origem == "N")
	{
		campo.style.background = "#FFFFFF";
	}
  else
	{
	campo.style.background = "#FDE7C6";
	}
}

//-------------------------------------------------------

function wopen(page,janela)
{
	var outraJanela =  window.open(page,janela,"toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes,copyhistory=no");
}

//-------------------------------------------------------

function contacasas(e,campo){
var codigo;
  
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}
	
	var virg = false;
	var j = 0;
	
	for(i=0;(i<campo.value.length);i++){
		if (virg == true)
			j += 1;
			
		if (j > 2){
			campo.value = campo.value.substring(0,i);
			break;
		}
		
		if (campo.value.charAt(i) == ",")
			virg = true;
	}
}

//-------------------------------------------------------

function formata(valor){
//Apaga a vírgula e os pontos
	var s1="";
	for(i=0;i<valor.length;i++){
		if (!(isNaN(valor.charAt(i)))){
			s1 += valor.charAt(i);}
	}
	valor = s1;
	
	//Retira os zeros da esquerda
	//for(i=0;(i<valor.length) && (valor.charAt(i) == 0);i++);
	//valor = valor.substring(i,valor.length);

	if (valor.length > 2){
		part1 = valor.substring(0,valor.length-2);
		part2 = valor.substring(valor.length-2,valor.length);

		for (i=part1.length-1,aux="",j=0;i >= 0;i--){
			aux += part1.charAt(i);
			j++;
			if ((j == 3) && (i > 0)){
				aux += ".";
				j = 0;
			}
		}
		for (i=aux.length-1,valor="";i >= 0;i--){
			valor += aux.charAt(i);}

		valor += "," + part2;
	}
	return valor;
}

//-------------------------------------------------------

function proxCampo(campoAtual){
    var Atual;
    
    Atual = -1;
    for (var i = 0; i < campoAtual.form.length; i++) {
      //if (campoAtual.form[i] == campoAtual && campoAtual.form[(i + 1)] && campoAtual.form[(i + 1)].type != "hidden") {
      
      if (campoAtual.form[i].name == campoAtual.name){
          Atual = i;
      }
      
      if ((Atual >= 0)&&(campoAtual.form[i].name != campoAtual.name)&&(campoAtual.form[i].name.substring(0,5) == "quant")){
          //alert(campoAtual.form[i].name.substring(5,11));
          
          campoAtual.form[i].focus();
          campoAtual.form[i].select();
          break;   
          
      }
      //if (campoAtual.form[i].type == campoAtual.form[(i + 1)].type) {
      //  alert(campoAtual.form[(i + 1)].name);
      //  if ((campoAtual.form[i+1].name.substring(0,1) != "p") && (campoAtual.form[i+1].name.substring(0,1) != "t")){
          //alert(campoAtual.form[(i + 1)].name); 
      //    campoAtual.form[(i + 1)].focus();
      //    break;   
      //  }
      //}  
    } 
}

//-------------------------------------------------------

         
function alteraquant(e,campo,pu,tot,co,cf){
	var codigo;       
         
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}                              
	     
	if (codigo == 13 && campo.value != ""){
		//if (document.getElementById(eval(campo.id)+1) != null)
		
    if ((campo.getAttribute("unm") == "GB") &&(campo.value != "1")){
        alert("Serviços com unid. GB devem ter quantidade igual a 1!");
        campo.value = "1";
    }
    
    proxCampo(campo);
    
    //if (document.getElementById(eval(campo.form[(i + 1)])) != null)
	    //{
			//document.getElementById(eval(campo.form[(i + 1)])).focus();
			//document.getElementById(eval(campo.form[(i + 1)])).select();
	    //}

		 //alert("plan_salvaquant.asp?cs="+campo.name+"&co="+co+"&cf="+cf+"&coef="+campo.value,'',"height=1,width=1,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes,copyhistory=no");
    
          
    //Ajax - 23/09/2014 window.open("plan_salvaquant.asp?cs="+campo.name+"&co="+co+"&cf="+cf+"&coef="+campo.value,'',"height=1,width=1,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes,copyhistory=no");
		//alteraQuant(campo.name.substring(5,11),co,cf,campo.value);
            
        alteraQuant(campo.getAttribute("codserv"),co,cf,campo.value);
        
    campo.style.backgroundColor = "#FFFFFF";
    
    setTimeout(preencheTotais(co), 10);
    
		//Apaga os pontos-----------------------------------------------------------
			var x="";
			for(i=0;i<pu.value.length;i++){
				if ((!(isNaN(pu.value.charAt(i)))) || (pu.value.charAt(i) == ",")){
					x += pu.value.charAt(i);}
			}
			pu.value = x;

		//Acrescenta "0" se iniciar em vírgula
		if (String(campo.value).indexOf(",") == 0){
			campo.value = "0" + campo.value;
		}
			
		//Apaga os pontos-----------------------------------------------------------
			var x="";
			for(i=0;i<campo.value.length;i++){
				if ((!(isNaN(campo.value.charAt(i)))) || (campo.value.charAt(i) == ",")){
					x += campo.value.charAt(i);}
			}
			campo.value = x;
		
		//Calcula o total------------------------------------------------------------
		valor = (Math.round((campo.value.replace(/,/g,".")*pu.value.replace(/,/g,"."))*100))/100;
		
		tot.value = valor;
		
		//Formata total--------------------------------------------------------------
		if (String(tot.value).indexOf(".") > 0){
			if (((String(tot.value).substring(String(tot.value).indexOf(".")+1,String(tot.value).length)).length) == 1){
				tot.value = tot.value + "0";
			}
		}
		else{
			tot.value = tot.value + ",00";
		}
		
		//Formata quant.-------------------------------------------------------------
		if (String(campo.value).indexOf(",") > 0){
			if (((String(campo.value).substring(String(campo.value).indexOf(",")+1,String(campo.value).length)).length) == 1){
				campo.value = campo.value + "0";
			}
		}
		else{
			campo.value = campo.value + ",00";
		}
		
		//Formata preço unit.-------------------------------------------------------------
		if (String(campo.value).indexOf(",") > 0){
			if (((String(campo.value).substring(String(campo.value).indexOf(",")+1,String(campo.value).length)).length) == 1){
				campo.value = campo.value + "0";
			}
		}
		else{
			campo.value = campo.value + ",00";
		}
		
		tot.value = formata(tot.value);
		campo.value = formata(campo.value);
		//pu.value = formata(pu.value);
		
		return false;
	}
	else
	{
		if (((codigo < 48) || (codigo > 57)) && (codigo != 44)){
			return false;
    }
    else{
      campo.style.backgroundColor = "#FDE7C6";
    }
	}
	
}

//-------------------------------------------------------

podeMover = false;

function moverVerifica(destino, co, td, grupodestino, subgrupodestino){
	to = document.fplan.origemtipo.value;
	grupoorigem = document.fplan.origemgrupo.value;
	subgrupoorigem = document.fplan.origemsubgrupo.value;
  msg = "";
        alert(to+" - "+td+" - "+grupoorigem+" - "+subgrupoorigem); 
  if (document.getElementById("moverItenscb").checked == true){
  
      if (to == "") {  msg = "Escolha a origem.";  }
       
    	if (destino == document.fplan.origem2.value){ msg = "Escolha outro destino."; }
    
    	if (to == "S" && td == "F"){ msg = "Serviços não podem ser movidos para Frentes.";}
    	
    	if (to == "S" && td == "G"){ msg = "Serviços não podem ser movidos para Grupos."; }
    	
    	if (to == "SG" && td == "F"){ msg = "Subgrupos não podem ser movidos para Frentes."; }
    	
    	if (to == "SG" && td == "S"){ msg = "Subgrupos não podem ser movidos para Serviços."; }
    	
    	if (to == "G" && td == "S"){ msg = "Grupos não podem ser movidos para Serviços."; }
    	
    	if (to == "G" && td == "SG"){ msg = "Grupos não podem ser movidos para Subgrupos."; }
    	
    	if (to == "F" && td != "F"){ msg = "Frentes só podem ser movidas para Frentes."; }
    	
      if (((grupoorigem < 32) || ((grupoorigem >= 48) && (grupoorigem < 50)) || (grupoorigem >= 55)) && ((to == "SG") || (to == "S")))
    	{
    	   
    		if ((grupoorigem != grupodestino) && (grupodestino != "") && (grupoorigem != "")) { msg = "Grupos diferentes.";}
        
        //subgrupodestino.substring(0,1) != "S"  -->  Subgrupos do SiiS
    		if ((subgrupoorigem != subgrupodestino) && (subgrupodestino != "") && (subgrupodestino.substring(0,1) != "S") && (to != "SG")) { msg = "Subgrupos diferentes."; }
    		
    	}
	
	} else {
	    msg = 'Para mover itens, ative a caixa de seleção "Mover".';
  }
	
	if (msg != ""){
	   msgMover = document.getElementById("msgMover");
	   
	   msgMover.style.display = "block";
	   msgMover.innerHTML = msg;
	         
	   podeMover = false;
	} else { 
      msgMover.style.display = "none"; 
      podeMover = true;
  }
		
}

//-------------------------------------------------------

function mover2(destino, co, td, grupodestino, subgrupodestino){
	to = document.fplan.origemtipo.value
	grupoorigem = document.fplan.origemgrupo.value
	subgrupoorigem = document.fplan.origemsubgrupo.value
  
	alert("plan_mover.asp?co="+co+"&Origem="+document.fplan.origem2.value+"&Destino="+destino+"&ServOrigem="+document.fplan.origemservico.value);

  if (podeMover){
	   //window.location = "plan_mover.asp?co="+co+"&Origem="+document.fplan.origem2.value+"&Destino="+destino+"&ServOrigem="+document.fplan.origemservico.value
	       $.ajaxSetup({
              'beforeSend' : function(xhr) {
                  xhr.overrideMimeType('text/html; charset=iso-8859-1');
              },
          });

    	   $.get("plan_mover.asp?co="+co+"&Origem="+document.fplan.origem2.value+"&Destino="+destino+"&ServOrigem="+document.fplan.origemservico.value, function(resultado){  }, 'html')
                .done(function(resultado) {
                    resposta = resultado;
                    //alert(resposta);
                    if (resposta == ""){
                         location.reload(); 
                    }else{
                         msgMoverErro = document.getElementById("msgMoverErro");
                    	   msgMoverErro.style.display = "block";
                    	   msgMoverErroConteudo.innerHTML = resposta;
                    }
                })
                .fail(function() { 
                });
            
	}
	
}

//-------------------------------------------------------

function findPosX(obj)
{
	var curleft = 0;
	if(obj.offsetParent)
		while(1)
		{
			curleft += obj.offsetLeft;
			if(!obj.offsetParent)
				break;
			obj = obj.offsetParent;
		}
	else if(obj.x)
		curleft += obj.x;
  
  PosX = curleft;
	return curleft;
	
	//PosX = (window.innerWidth / 2) + 550;
}

function findPosY(obj,opc)
{
	var curtop = 0;
	
	if(obj.offsetParent)
		while(1)
		{
			curtop += obj.offsetTop;
			if(!obj.offsetParent)
				break;
			obj = obj.offsetParent;
		}
	else if(obj.y)
		curtop += obj.y;

  if (opc == 1) {
      PosY = curtop - document.getElementById("tableScroll").scrollTop;
  } else {
      PosY = curtop;
  }
      
  //alert(PosY);
	return curtop;
	
	
	
	//PosY = (window.innerHeight / 2) - 150;
}

//-------------------------------------------------------

function PosicionarDiv(campo,tc,co,cf,no,visivel){  
  var conteudo = document.getElementById("div1");
  
  if (visivel){
                                                  
    conteudo.style.display = "block";
    conteudo.style.left = findPosX(campo);
    conteudo.style.top = findPosY(campo,1)-1;
      
    window.campoalteradescr.value = no;
    window.campoalteradescr.tc = tc;
    window.campoalteradescr.co = co;
    window.campoalteradescr.cf = cf;
    window.campoalteradescr.focus();
  }
  else{
    conteudo.style.display = "none";
  }
}


//-------------------------------------------------------

function janelaImportXLS(carreg){
    var xls1 = document.getElementById("divimportXLS_1");
    var xls2 = document.getElementById("divimportXLS_2");
    
    if (carreg){
        xls1.style.display = "none";
        xls2.style.display = "block";
    }
    else{
        xls1.style.display = "block";
        xls2.style.display = "none";
    }
}



//-------------------------------------------------------

function alterardescr2(tc,co,cf,no){

//alert(tc+" - "+co+" - "+cf+" - "+no);

    switch (tc){
  		case "F" : 
        
  			nome=(no.replace(/¨/g,"'")).replace(/§/g,String.fromCharCode(34));
  			if (nome != null){
  				if (nome == ""){
  					alert("Descrição da Frente inválida!");
  				}
  				else{
  					window.location= "plan_frente_sql.asp?CodOrcamento="+co+"&CodFrente="+cf+"&NomeFrente="+nome+"&Tipo=A";
  				}
  			}
  			break;
  		case "G" : 
  			nome=(no.replace(/¨/g,"'")).replace(/§/g,String.fromCharCode(34));
  			if (nome != null){
  				if (nome == ""){
  					alert("Descrição do Grupo inválida!");
  				}
  				else{
  					window.location= "plan_grupo_sql.asp?CodOrcamento="+co+"&CodSubFrente="+cf+"&NomeSubFrente="+nome+"&Tipo=A";
  				}
  			}
  			break;
  		case "SG" : 
  			nome=(no.replace(/¨/g,"'")).replace(/§/g,String.fromCharCode(34));
  			if (nome != null){
  				if (nome == ""){
  					alert("Descrição do Subgrupo inválida!");
  				}
  				else{
  					window.location= "plan_subgrupo_sql.asp?CodOrcamento="+co+"&CodSSubFrente="+cf+"&NomeSSubFrente="+nome+"&Tipo=A";
  				}
  			}
  			break;
  	}

} 

//-------------------------------------------------------
function alterardescr(e,tc,co,cf,no){
  var codigo;
   
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}
	
	if (codigo == 13 || codigo == 0){
  	switch (tc){
  		case "F" : 
        
  			nome=(no.replace(/¨/g,"'")).replace(/§/g,String.fromCharCode(34));
  			if (nome != null){
  				if (nome == ""){
  					alert("Descrição da Frente inválida!");
  				}
  				else{
  					window.location= "plan_frente_sql.asp?CodOrcamento="+co+"&CodFrente="+cf+"&NomeFrente="+nome+"&Tipo=A";
  				}
  			}
  			break;
  		case "G" : 
  			nome=(no.replace(/¨/g,"'")).replace(/§/g,String.fromCharCode(34));
  			if (nome != null){
  				if (nome == ""){
  					alert("Descrição do Grupo inválida!");
  				}
  				else{
  					window.location= "plan_grupo_sql.asp?CodOrcamento="+co+"&CodSubFrente="+cf+"&NomeSubFrente="+nome+"&Tipo=A";
  				}
  			}
  			break;
  		case "SG" : 
  			nome=(no.replace(/¨/g,"'")).replace(/§/g,String.fromCharCode(34));
  			if (nome != null){
  				if (nome == ""){
  					alert("Descrição do Subgrupo inválida!");
  				}
  				else{
  					window.location= "plan_subgrupo_sql.asp?CodOrcamento="+co+"&CodSSubFrente="+cf+"&NomeSSubFrente="+nome+"&Tipo=A";
  				}
  			}
  			break;
  	}
  }
}

//-------------------------------------------------------

function ExcluirSelec(form)
{
		if (confirm ("Deseja realmente excluir os itens selecionados?"))
			return true;
		else
			return false;
}

//-------------------------------------------------------

function excluir(opc,co,cf,csf,cssf,lc,cs,cun)
{
  //alert(csf+" - "+cssf+" - "+lc);
	switch (opc){
		case "frente" :
			if (confirm ("Deseja realmente excluir a frente?"))
				window.location = "plan_frente_sql.asp?CodOrcamento="+co+"&CodFrente="+cf+"&Tipo=E";
			break;
		case "grupo" :
			if (confirm ("Deseja realmente excluir o grupo?"))
				window.location = "plan_grupo_sql.asp?CodOrcamento="+co+"&CodFrente="+cf+"&CodSubFrente="+csf+"&LimiteCodFrente="+lc+"&Tipo=E";
			break;
		case "subgrupo" :
			if (confirm ("Deseja realmente excluir o subgrupo?"))
				window.location = "plan_subgrupo_sql.asp?CodOrcamento="+co+"&CodSubFrente="+csf+"&CodSSubFrente="+cssf+"&LimiteCodSubFrente="+lc+"&Tipo=E";
			break;
		case "servico" :
			if (confirm ("Deseja realmente excluir o serviço?"))
				window.location = "plan_servico_sql.asp?CodOrcamento="+co+"&CodFrente="+cf+"&CodServico="+cs+"&CodUN="+cun+"&Tipo=E";
			break;
	}
}

//-------------------------------------------------------

//Função para seleção múltipla - Julio - 09/10/2012
function selecionarGrupo(obj){
  var range = "";
  var i = 0;
  var fim=0;
  var checar=false;
  
  //alert(obj.id);
  
  //Desmarca todos: frentes, grupos e subgrupos relacionados
  if (document.getElementById(obj.id).checked == true){
      for(i=0;i<document.getElementById('PLAN_TABELA').rows.length;i++){
      
          if (
                ((Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) == obj.id.substring(2,5)+"000000000") ||
                (Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) == obj.id.substring(2,8)+"000000") ||
                (Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) == obj.id.substring(2,11)+"000")) &&
                (Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) != obj.id.substring(2,14))
              ){
              //alert("x");
              document.getElementById(Trim("cb"+document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText)).checked = false;
          }
          
      }
  }
                        
  //Define o alcance da marcação
  if (obj.id.substring(5,14) == "000000000"){
                
                fim = 3;
                range = obj.id.substring(2,5);
                checar=true;
  }
  else if (obj.id.substring(8,14) == "000000"){
                fim = 6;
                range = obj.id.substring(2,8);
                checar=true;
  }
  else if (obj.id.substring(11,14) == "000"){
                fim = 9;
                range = obj.id.substring(2,11);
                checar=true;
  }
  
  //Marca ou desmarca os grupos, subgrupos e itens relacionados
  if (checar){
        for(i=obj.parentNode.parentNode.rowIndex+1;i<document.getElementById('PLAN_TABELA').rows.length;i++){
          if (document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText.substring(0,fim) == range){
              //document.getElementById(Trim("cb"+document.getElementById('PLAN_TABELA').rows[i].cells[2].innerText)).checked = document.getElementById(obj.id).checked;
              document.getElementById(Trim("cb"+document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText)).checked = false;
              
          }
          
        }
  }
}

//-------------------------------------------------------

function tiraframe(){
			//parent.princ.cols = "*";
			//parent.frames["princ"].cols = "*";
			parent.document.getElementById("princ").cols = "*";
			
}

//-------------------------------------------------------

function poeframe(){
			parent.princ.cols = "*,163";
}

//-------------------------------------------------------

function IncluirAlterar(form){
	if ( EstaVazio(form.NomeFrente.value) )
	   	{alert("Preencha o campo \"Frente\"");return false;}
}

//-------------------------------------------------------

window.defaultStatus="Carregando a planilha...";

//-------------------------------------------------------

function PDiv(visivel){
      var conteudo = document.getElementById("divComboNivel");
      if (visivel){
        //conteudo.style.left = findPosX(campo)-760;
        //conteudo.style.top  = findPosY(campo,1);
        
        //Verifica se a janela vai aparecer fora da tela
        if (PosY+8+parseInt(document.getElementById("divComboNivel").style.height.replace("px", '')) > window.innerHeight){
            conteudo.style.left = PosX-parseInt(document.getElementById("divComboNivel").style.width.replace("px", ''));
            conteudo.style.top  = window.innerHeight - parseInt(document.getElementById("divComboNivel").style.height.replace("px", '')) - 43; 
             
        } else {
            conteudo.style.left = PosX-parseInt(document.getElementById("divComboNivel").style.width.replace("px", ''));
            conteudo.style.top  = PosY;
            
        }

        conteudo.style.display = "block";
        
        PDiv3(false);
        PDivGM(false);
        PDivPS(false);
      }
      else{
        conteudo.style.display = "none";
      }

    }
    
//-------------------------------------------------------

function PDiv2(visivel){  
      var conteudo = document.getElementById("divServ");
      if (visivel){
       // conteudo.style.top  = e.y;
       // conteudo.style.left = e.x;
        
        //conteudo.style.left = findPosX(campo)-910;
        //conteudo.style.top  = findPosY(campo,1)+25;

      conteudo.style.display = "block";
      }
      else{
      conteudo.style.display = "none";
      }

    }
    
//-------------------------------------------------------

function PDiv3(visivel){
      var conteudo = document.getElementById("divMenu");
      if (visivel){
        //conteudo.style.left = findPosX(campo)-80;
        //conteudo.style.top  = findPosY(campo,1)+25;
        
        //Verifica se a janela vai aparecer fora da tela
        if (PosY+8+parseInt(document.getElementById("divMenu").style.height.replace("px", '')) > window.innerHeight){
            conteudo.style.left = PosX-93;
            conteudo.style.top  = window.innerHeight - parseInt(document.getElementById("divMenu").style.height.replace("px", '')) - 20;  
        } else {
            conteudo.style.left = PosX-93;
            conteudo.style.top  = PosY+8;
        }
        
        conteudo.style.display = "block";
        
        PDiv(false);
        PDivGM(false);
        PDivPS(false);
      }
      else{
        conteudo.style.display = "none";
      }

    }
    

//-------------------------------------------------------

function PDivGM(visivel){
      var conteudo = document.getElementById("divGM");
      if (visivel){
        //Verifica se a janela vai aparecer fora da tela
        if (PosY+8+parseInt(document.getElementById("divGM").style.height.replace("px", '')) > window.innerHeight){
            conteudo.style.left = PosX-400;
            conteudo.style.top  = window.innerHeight - parseInt(document.getElementById("divGM").style.height.replace("px", '')) - 43;  
        } else {
            conteudo.style.left = PosX-400;
            conteudo.style.top  = PosY+5;
        }
        
        conteudo.style.display = "block";
        
        PDiv(false);
        PDiv3(false);
        PDivPS(false);
      }
      else{
        conteudo.style.display = "none";
      }

    }
    
//-------------------------------------------------------

function PDivPS(visivel){
      var conteudo = document.getElementById("divPS");
      
      if (visivel){
        //Verifica se a janela vai aparecer fora da tela
        if (PosY+8+parseInt(document.getElementById("divPS").style.height.replace("px", '')) > window.innerHeight){
            conteudo.style.left = PosX-550;
            conteudo.style.top  = window.innerHeight - parseInt(document.getElementById("divPS").style.height.replace("px", '')) - 43;  
        } else {
            conteudo.style.left = PosX-550;
            conteudo.style.top  = PosY+5;
        }
        
        conteudo.style.display = "block";
        
        PDiv(false);
        PDiv3(false);
        PDivGM(false);
      }
      else{
        conteudo.style.display = "none";
      }

    }
    
//-------------------------------------------------------

function preenchecombonivel(serv,nivel,i0,linha,codorcamento,codfrente,tipo,filtro, filtroD,GM,LC116,NBS)
{
        //alert(LC116+" - "+NBS);
        //alert(codfrente);
        //alert("Ajax/objnivel.asp?codservico="+serv+"&nivel="+nivel+"&i0="+i0+"&linha="+linha+"&codorcamento="+codorcamento+"&codfrente="+codfrente+"&tipo="+tipo); 
        
               var comboNivel = createXMLHTTP();
                                                                                                                                                                                                 
        	   document.all.divComboNivel.innerHTML = "<img src='img/loading.gif' border='0' width='90'>";
	                     
               comboNivel.open("post", "Ajax/objnivel.asp?codservico="+serv+"&nivel="+nivel+"&i0="+i0+"&linha="+linha+"&codorcamento="+codorcamento+"&codfrente="+codfrente+"&tipo="+tipo+"&filtro="+filtro+"&filtroD="+filtroD+"&GM="+GM+"&LC116="+LC116+"&NBS="+NBS, true);    
                
               comboNivel.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

               comboNivel.onreadystatechange=function(){
                          if (comboNivel.readyState==4){

                            	//Coloca o conteúdo da consulta na DIV da planilha
                            		document.all.divComboNivel.innerHTML = comboNivel.responseText;
                            		//PDiv3(false);
                            		//PDivPS(false);
                                PDiv(true);	
                          }
              }

                                      comboNivel.send(serv);
                                      
}



//-------------------------------------------------------


function preencheTotais(codorcamento)
{
     if (comTotais == true) {
             var comboNivel = createXMLHTTP();
             var totais = document.getElementById("divTotais");
             var totPlan = 0;
             
             $("#Calculando").modal("show");
                                  
             comboNivel.open("post", "Ajax/plan_totais.asp?codorcamento="+codorcamento, true); 
        
             comboNivel.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
        
             comboNivel.onreadystatechange=function(){
                        if (comboNivel.readyState==4){
                    
                          	//Coloca o conteúdo da consulta na DIV
                          		document.all.listaTotais.innerHTML = comboNivel.responseText;
                          		
                          		totais.style.display = "block";
                          		
                          		for(i=0;i<document.getElementById('PLAN_TABELA').rows.length;i++){
                                  //alert(document.getElementById('PLAN_TABELA').rows[i].cells[7].innerText);   
                                  for(j=0;j<document.getElementById('listaTotais').rows.length;j++){
                                      //alert(document.getElementById('listaTotais').rows[i].cells[1].innerText); 
                                      
                                      if (i==0){
                                          if (document.getElementById('listaTotais').rows[j].cells[0].innerText.substring(2,8) == "000000"){
                                              totPlan = totPlan + parseFloat(document.getElementById('listaTotais').rows[j].cells[1].innerHTML.replace(',','.'));
                                          }
                                      } 
                                        
                                      if (document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText == document.getElementById('listaTotais').rows[j].cells[0].innerText){
                                          document.getElementById('PLAN_TABELA').rows[i].cells[7].innerHTML = "<b>" + parseFloat(document.getElementById('listaTotais').rows[j].cells[1].innerHTML.replace(',','.')).toLocaleString('pt-br',{ minimumFractionDigits: 2, maximumFractionDigits: 2 }) + "</b>";
                                      } 
                                  } 
                              }
                              document.getElementById("TotalPlan").innerText = "Total da Planilha: " + totPlan.toLocaleString('pt-br',{ minimumFractionDigits: 2, maximumFractionDigits: 2 });
                              $("#Calculando").modal("hide");
                              totais.style.display = "none";
                                  
                        }
            }
        
                                    comboNivel.send(codorcamento);
                                    
    } 
    else{
        document.getElementById("TotalPlan").innerText = "";
        
        if (document.getElementById('PLAN_TABELA').rows[1].cells[7].innerText != ""){
            for(i=0;i<document.getElementById('PLAN_TABELA').rows.length;i++){
                if (document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText.substring(6,8) == '00'){
                    document.getElementById('PLAN_TABELA').rows[i].cells[7].innerText = "";
                }
            }
        //document.getElementById("TotalPlan").innerText = "";
        }
    }
                            
}




//-------------------------------------------------------


//Tela com os grupos de Mercadorias
function GrpMercad(linha,codorcamento,codfrente,filtro)
{
    var gm = createXMLHTTP();
    
    //$(obj).popover('hide');
    
		document.all.divGM.innerHTML = "<img src='img/loading.gif' border='0' width='90'>";
	 
               gm.open("post", "Ajax/gm_lista.asp?codorcamento="+codorcamento+"&codfrente="+codfrente+"&linha="+linha+"&filtro="+filtro, true); 

               gm.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

               gm.onreadystatechange=function(){
                          if (gm.readyState==4){

                            	//Coloca o conteúdo da consulta na DIV da planilha
                            		document.all.divGM.innerHTML = gm.responseText;
                            		//PDiv3(false);
                                //PDiv(true);
                                
                                PDivGM(true);
                                	
                          }
              }

                                gm.send(codorcamento);
}



//-------------------------------------------------------

function pesq(e,co,cf){
    if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}                              
	   
	if (codigo == 13){
    //alert(document.getElementById("codserv").value + " - " + document.getElementById("descrserv").value + " - " + co + " - " + cf);
    //alert(document.getElementById("descrserv").value);
    PesqServ(co,cf,document.getElementById("codserv").value,document.getElementById("descrserv").value)
  }
}

//-------------------------------------------------------

function pesqGM(e,linha,co,cf,filtro){
    if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}                              
	   
	if (codigo == 13){
	  GrpMercad(linha,co,cf,filtro); 
    //PesqServ(co,cf,document.getElementById("codserv").value,document.getElementById("descrserv").value)
  }
}

//-------------------------------------------------------

//31/01/19 - Tela para pesquisa e inserção de serviço
function PesqServ(codorcamento,codfrente,cs,ds)
{
    var ps = createXMLHTTP();
    
    ps.open("post", "Ajax/pesq_servico.asp?codorcamento="+codorcamento+"&codfrente="+codfrente+"&cs="+cs+"&ds="+ds, true); 

    ps.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

    ps.onreadystatechange=function(){
        if (ps.readyState==4){

            //Coloca o conteúdo da consulta na DIV da planilha
            document.all.divPS.innerHTML = ps.responseText;
            //PDiv3(false);
            //PDiv(false);
            PDivPS(true);
                                	
        }
    }

    ps.send(codorcamento);
}

function fecharTodos(){
    PDiv(false);
    PDiv3(false);
    PDivGM(false);
    PDivPS(false);
}


</script>


</head>

<body bgcolor="#FFFFFF" text="#000000" link="#000099" vlink="#990000" alink="#FF0000" onload="preencheTotais(<%=codorcamento%>);">


<!--Carrega o combo do filtro da planilha------------------------------------>
			<% 
            'if Session("Filtro") = "" then 
                   Session("Filtro") = "" 
            			 'SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente from frenteservico fs where (right(codfrente,2) <> '00') and (fs.codorcamento = " & CodOrcamento & ") UNION select Cast((CASE WHEN LEN(codfrente) < 12 THEN '0' ELSE '' END + Cast(codfrente as varchar(12))) as varchar(12)) as codfrente from orcamentofrente where codorcamento = " & CodOrcamento & " order by codfrente"
            			 SQL = "select RIGHT('0'+convert(VARCHAR(8),codfrente),8) as codfrente from orcamentofrente where codorcamento = " & CodOrcamento & " order by codfrente"
                     
            			 Set RSFiltro = CONN.Execute(SQL) 
            			 do while not RSFiltro.eof
                       Session("Filtro") = Session("Filtro") & RSFiltro("codfrente") & "#" 					
            			 RSFiltro.movenext
            			 loop
            			 RSFiltro.close
            'end if
      %>
<!--------------------------------------------------------------------------->


    <!-- Modal -Calculando-->
    <div class="modal fade" id="Calculando" tabindex="-1" role="dialog" aria-labelledby="Calculando" aria-hidden="true">
      <div class="modal-dialog modal-xl" role="document">
        <div class="modal-content" style="box-shadow: 0 0 0 0px black;border: none;background-color: rgb(0,0,0,0)">
          <div class="modal-body" id="divDetCalc" align="center">
                <div class="spinner-border text-white" role="status" style="width: 5rem; height: 5rem;">
                  <span class="sr-only"></span>
                </div>
                <br><br>
                <div style="-webkit-text-stroke-width: 0.8px;-webkit-text-stroke-color: #000;color: white;font-size: 2em;">
                    <b>Calculando...</b>
                </div>
          </div>
        </div>
      </div>
    </div>
    
    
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
                    <b>Carregando a planilha, aguarde...</b>
                </div>
          </div>
        </div>
      </div>
    </div>
    
    
    <script>
        //Modal de carregamento. Coloquei assim pq dava erro no carregamento.
        var locModal = document.getElementById("Carregando");
        
        locModal.style.backgroundColor = 'rgba(0,0,0,0.5)';
        locModal.style.display = "block";
        locModal.style.paddingRight = "17px";
        locModal.className="modal fade show"; 
    
    </script>
    
        
    <!-- Modal -Incluir Frente-->
    <div class="modal fade" id="IncFrente" tabindex="-1" role="dialog" aria-labelledby="IncFrente" aria-hidden="true">
      <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="IncFrenteLabel">Inclusão de Frente</h5>
            <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#IncFrente").modal("hide");'>
              <span aria-hidden="true">X</span>
            </button>
          </div>
          
          <form action="_plan_frente_sql.asp" name="incluiralterarfrente" onSubmit="return IncluirAlterar(this);">
              <div class="modal-body" id="divIncFrente">
                        <input type="text" class="form-control" required name="NomeFrente" maxlength="40" placeholder="Digite a descrição da nova frente">
                        <input type="hidden" name="codorcamento" value="<%=CodOrcamento%>">
                        <input type="hidden" name="tipo" value="I">
              </div>
              <div class="modal-footer">
                  <button type="submit" class="btn btn-success">Incluir</button>
                  <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#IncFrente").modal("hide");'>Cancelar</button>
              </div>
          </form>
        </div>
      </div>
    </div>
    
    
    
    <!-- Modal -Alterar Descrição-->
    <div class="modal fade" id="AltDescr" tabindex="-1" role="dialog" aria-labelledby="AltDescr" aria-hidden="true">
      <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="AltDescrLabel">Alteração de Especificação</h5>
            <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#AltDescr").modal("hide");'>
              <span aria-hidden="true">X</span>
            </button>
          </div>
          
              <div class="modal-body" id="divDetAltDescr">
                        <b>Especificação Atual:</b> <input type="text" class="form-control" name="descrAntiga" id="descrAntiga" value="" readonly><br>
                        <b>Nova Especificação:</b><input type="text" class="form-control" required name="novaDescr" id="novaDescr" maxlength="40" placeholder="Digite a nova descrição">
                        <input type="hidden" name="codorcamentoAltDescr" id="codorcamentoAltDescr" value="<%=CodOrcamento%>">
                        <input type="hidden" name="origemtipoAltDescr" id="origemtipoAltDescr" value="">
                        <input type="hidden" name="codfrenteAltDescr" id="codfrenteAltDescr" value="">
                        
              </div>
              <div class="modal-footer">
                  <button type="button" class="btn btn-success" onclick='alterardescr2(document.getElementById("origemtipoAltDescr").value,document.getElementById("codorcamentoAltDescr").value,document.getElementById("codfrenteAltDescr").value,document.getElementById("novaDescr").value);'>Alterar</button>
                  <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#AltDescr").modal("hide");'>Cancelar</button>
              </div>
    
        </div>
      </div>
    </div>
    
    
    
    <!-- Modal -Excluir Itens-->
    <div class="modal fade" id="Excluir" tabindex="-1" role="dialog" aria-labelledby="Excluir" aria-hidden="true">
      <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content" style="box-shadow: 0 0 0 5px red;border: none;">
          <div class="modal-header">
            <h5 class="modal-title" id="ExcluirLabel">Exclusão de itens</h5>
            <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#Excluir").modal("hide");'>
              <span aria-hidden="true">X</span>
            </button>
          </div>
          <div class="modal-body" id="divDetExcItens">
                Deseja realmente excluir os itens selecionados?
          </div>
          <div class="modal-footer">
              <button type="button" class="btn btn-danger" onClick="javascript:document.fplan.submit();">Excluir</button>
              <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#Excluir").modal("hide");'>Cancelar</button>
          </div>
        </div>
      </div>
    </div>
    
    
    
    <!-- Modal -Somar planilha-->
    <div class="modal fade" id="SomarPlan" tabindex="-1" role="dialog" aria-labelledby="SomarPlan" aria-hidden="true">
      <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="SomarPlanLabel">Somar Planilhas</h5>
            <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#SomarPlan").modal("hide");'>
              <span aria-hidden="true">X</span>
            </button>
          </div>
              
              <form action="somaplanExec.asp" name="form1" action="get">
              
                    <div class="modal-body" id="SomarPlanX">
                              <b>SELECIONE A PLANILHA QUE DEVERÁ SER ADICIONADA:</b>
                                
                              <% 
                                  SQL = "select codorcamento, Left(descricao,80) as descricao from orcamento where (SPOHana=1) and (codun="&session("codun") & " or codadmin="&session("codun") & ") order by codorcamento desc"
                                  Set myRs = Server.CreateObject("ADODB.Recordset")
                                  Set myRs = CONN.Execute(SQL) 
                              %>
                              
                                  <input type="hidden" value="<%=CodOrcamento%>" name="Plan1">
                                  <br>
                                  <SELECT id="select2" name="Plan2" style="font-size:13px"> 
                                    		<%Do while not myrs.EOF%>
                                    				<OPTION value=<%=myRS("codorcamento")%>><%=myRS("codorcamento")&" - "&myRS("descricao")%></OPTION>
                                    		<%myrs.MoveNext%>
                                			  <%loop%>
                              		</SELECT>
                              
                              
                    </div>
                    
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-success">Somar</button>
                        <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#SomarPlan").modal("hide");'>Cancelar</button>
                    </div>
              
              </form>
              
              
    
        </div>
      </div>
    </div>




<!-- Modal -Atualizar Quantidades-->
<div class="modal fade" id="AtualizaQuant" tabindex="-1" role="dialog" aria-labelledby="AtualizaQuant" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="AtualizaQuantLabel">Atualizar quantidades (Excel)</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#AtualizaQuant").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
          
                <div class="modal-body" id="SomarPlanX">
                          Selecione o arquivo excel para a atualização das quantidades, seguindo o modelo disponibilizado:
                            
                          <form name="frmSend" method="POST" enctype="multipart/form-data" action="upload.asp?origem=quant&codorcamento=<%=CodOrcamento%>" style="margin: 8">
                              <br>
                              <div class="mb-3">
            					           <input type="file" NAME="importXLS" id="importXLS" accept=".xlsx" class="form-control form-control-sm" onchange="document.frmSend.submit();">
            					        </div>
            					    </form>
                          
                </div>
                
                <div class="modal-footer">
                    <a href="download/diversos/ModeloAtualizaQuant.xlsx" class="btn btn-primary">Download do Modelo</a>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#AtualizaQuant").modal("hide");'>Cancelar</button>
                </div>

    </div>
  </div>
</div>



<!-- Modal -Importar Planilha Excel-->
<div class="modal fade" id="ImportPlan" tabindex="-1" role="dialog" aria-labelledby="ImportPlan" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="ImportPlanLabel">Importar Planilha (Excel)</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#ImportPlan").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
          
                <div class="modal-body" id="ImportPlanX">
                          
                          <div id="divimportXLS_1">
                          
                              Selecione o arquivo excel para importação, seguindo o modelo disponibilizado:
                              <form name="frmSendImport" method="POST" enctype="multipart/form-data" action="upload.asp?origem=import&codorcamento=<%=CodOrcamento%>" style="margin: 8">
                                  <br>
                                  <div class="mb-3">
                					           <input type="file" NAME="importXLS2" id="importXLS2" accept=".xlsx" class="form-control form-control-sm" onchange="janelaImportXLS(true);document.frmSendImport.submit();">
                					        </div>
                					    </form>
                					    
                					    <div align="right">
                                            <a href="download/diversos/ModeloImportPlan.xlsx" class="btn btn-primary">Download do Modelo</a>
                                        </div>
                          </div>
                          
                		  <hr>
                          
                          <%'' if session("codusuario") = 1 then%>
                                <h5>Importar Planilha (Projetista)</h5>
                                
                                <div id="divimportModProj">
                                    Selecione o arquivo exportado pelo módulo projetista:<br><br>
                                        <div align="center">
                                            <input type="file" name="importProj" id="importProj" accept=".txt" class="form-control form-control-sm" onchange="readFile(document.getElementById('importProj').files[0],<%=CodOrcamento%>);">
                                		</div>
                                        
                                </div>
                                <br>
                                <hr>
                                
                                <div align="right">
                                    <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#ImportPlan").modal("hide");'>Cancelar</button>
                                </div>
                                     
                          <%'' end if %>
                          
                          
                          <div id="divimportXLS_2" align="center">
                              <div class="spinner-border text-primary" role="status" style="width: 4rem; height: 4rem;">
                                <span class="sr-only"></span>
                              </div>
                              <div valign="middle">
                                  <br>
                                  Aguarde, importando a planilha...
                              </div>
                          </div>
                          
                </div>
                
                

    </div>
  </div>
</div>
    
    

    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
    
                    <!--Julio - 03/10/06----------------------------------
                    	 BLOQUEIO ACESSO NÃO AUTORIZADO-->
                      <%
                      if CodOrcamento = "" then
                    	 CodOrcamentoTemp = 0
                      else
                    	 CodOrcamentoTemp = CodOrcamento
                      end if
                    
                      %>
                    
                      <!--#include file="include/bloqueio.asp"-->
                    
                      <!---------------------------------------------------->
                    
                    
                    <%
                    set RsBloqueio=nothing
                    set RsDescrOrc=conn.Execute("SELECT Descricao, DataI0 FROM orcamento WHERE CodOrcamento = "& CodOrcamento)
                    Descricao = RsDescrOrc("Descricao")
                    DataI0 = RsDescrOrc("DataI0")
                    set RsDescrOrc=nothing
                    
                    response.write("<script>is_i0="& DataI0 &"</script>")
                    %>
    
    
    
    <div style="background-color:#fff;width: 100%;align:center;height: 91%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; width: 100%; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: left;">
        
            <table width="90%" align="center">
                <tr>
                    <td width="40%" align="left" style="font-size:20px; color: #fff;">
                        Planilha para Orçamento
                    </td>
                    
                    <td width="12%" align="left">
                        <div class="dropdown">
                              <button class="btn btn-light dropdown-toggle" style="height: 32px; width: 140px !important;font-size:14px;" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
                                  VISUALIZAÇÕES
                              </button>
                              <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton" style="background-color: #FFFFE0;" >
                                  
                                          <li><a class="dropdown-item" href="javascript:wopen('orc_resumoservicos_lis.asp?CodOrcamento=<% =CodOrcamento %>&TipoPrint=0','resumoservicos');">Serviços</a></li>
                                          <li><a class="dropdown-item" href="javascript:wopen('orc_resumofrentes_lis.asp?CodOrcamento=<% =CodOrcamento %>&TipoPrint=0','resumofrentes');">Frentes</a></li>
                                          <li><a class="dropdown-item" href="javascript:wopen('orc_resumogrupos_lis.asp?CodOrcamento=<% =CodOrcamento %>&TipoPrint=0','resumogrupos');">Grupos</a></li>
                                          <li><a class="dropdown-item" href="javascript:wopen('orc_participacaoservicos_lis.asp?CodOrcamento=<% =CodOrcamento %>','participacaoservicos');">Participação</a></li>
                                          <li><a class="dropdown-item" href="javascript:wopen('sysorc_relatorio_12_1.asp?CodOrcamento=<% =CodOrcamento %>','listaofertados');">Lista Ofertados</a></li>
                                          
                                          <%if session("codusuario") = 1 then%>
                                            <li><a class="dropdown-item" href="javascript:wopen('orc_avalia.asp?CodOrcamento=<% =CodOrcamento %>','avaliacao');">Avaliação</a></li>
                                          <%end if%>
                                  
                              </ul>
                              
                        </div>
                    </td>
                    
                    <td width="12%" align="left">
                        <div class="dropdown">
                              <button class="btn btn-light dropdown-toggle" style="height: 32px; width: 140px !important;font-size:14px;" type="button" id="dropdownMenuButton2" data-bs-toggle="dropdown" aria-expanded="false">
                                  OPÇÕES
                              </button>
                              <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton" style="background-color: #FFFFE0;">
                                  
                                          <li><a class="dropdown-item" href="javascript:wopen('orc_cons.asp?CodOrcamento=<%=CodOrcamento%>','depura');">Depuração</a></li>
                                          <li><a class="dropdown-item" href="orc_geraZIP.asp?codorcamento=<%=CodOrcamento%>&i0=<%=DataI0%>">Download das Regulamentações</a></li>
                                          <li><a class="dropdown-item" href="orc_exportaplan.asp?CodOrcamento=<%=CodOrcamento%>">Exportar (excel)</a></li>
                                          <li><a class="dropdown-item" href="orc_servicoespecial_alt.asp?CodOrcamento=<%=CodOrcamento%>">Serviços Especiais</a></li>

                              </ul>
                        </div>
                    </td>
                    
                    <td width="12%" align="left">
                        <div class="dropdown">  
                              <button class="btn btn-light dropdown-toggle" style="height: 32px; width: 140px !important;font-size:14px;" type="button" id="dropdownMenuButton4" data-bs-toggle="dropdown" aria-expanded="false">
                                  AÇÕES
                              </button>
                              <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton" style="background-color: #FFFFE0;">
                                  
                                          <li><a class="dropdown-item" href="#" onclick='$("#IncFrente").modal("show");'>Incluir Frente</a></li>
                                          <li><a class="dropdown-item" href="ReordenarPorCodServico.asp?CodOrcamento=<%=CodOrcamento%>">Reordenar por nº do preço</a></li>
                                          <li><a class="dropdown-item" href="#" onclick='$("#SomarPlan").modal("show");'>Somar Planilhas</a></li>
                                          
                                          <!------- HANA ----
                                          <li><a class="dropdown-item" href="#" onclick='$("#AtualizaQuant").modal("show");'>Atualizar quantidades (Excel)</a></li>
                                          ------------------->
                                          
                                          <li><a class="dropdown-item" href="#" onclick='janelaImportXLS(false);$("#ImportPlan").modal("show");'>Importar Planilhas</a></li>
                                          
                                          
                                          <div class="dropdown-divider"></div>
                                          <li><a class="dropdown-item" href="#" onclick='$("#Excluir").modal("show");'>Excluir itens selecionados</a></li>
                                  
                              </ul>
                        </div>                       
                        
                    </td>
                    
                    <td width="12%" align="left">
                        <div class="selectWrapper">
                            <select name="opcFiltro" id="opcFiltro" class="selectBox" style="height: 32px; width: 140px !important;font-size:14px;text-align-last:center;" onchange="javascript:window.location = 'plan_planilha3.asp?codorcamento=<%=codorcamento%>&filtro='+ this.value + '&comtotais=' + document.getElementById('comTotaiscb').checked +'&tipo=' + document.getElementById('opcFiltro').options[document.getElementById('opcFiltro').selectedIndex].getAttribute('tp') + '&combofiltro=<%=request("combofiltro")%>'" style="font-size:11px">
                        	       <option style="background-color:#396da0;color: #fff;">FILTROS</option>
                        	       <option value="000000" style="background-color:#FFFFE0;">&nbsp;&nbsp;&nbsp;Frentes</option>
                        	       
                                   <!-----------------
                                   <option value="99" tp="GM" style="background-color:#FFFFE0;">&nbsp;&nbsp;&nbsp;Grupo de Mercadorias&nbsp;&nbsp;&nbsp;</option>
                        	       ------------------->
                                   
                                   <option value="" style="background-color:#FFFFE0;">&nbsp;&nbsp;&nbsp;Planilha Completa</option>
                        	       
                        	       <optgroup label="Itens" style="background-color:#396da0;color: #fff;">
                        	       
                                  <%Vet = Split(Session("Filtro"),"#")
                                  
                                  For i = 0 To Ubound(Vet)-1
                                    xxx = xxx + 1
                                    if right(Vet(i),6) = "000000" then
                                      'tp = "F"
                                    %>
                                        <option value="<%=Vet(i)%>" tp="F" style="background-color:#FFFFE0;color: #000;"><%=Vet(i)%></option>
                                    <%
                                    elseif right(Vet(i),4) = "0000" then
                                      'tp = "G"
                                    %>
                                        <option value="<%=Vet(i)%>" tp="G" style="background-color:#FFFFE0;color: #000;">&nbsp;&nbsp;&nbsp;<%=Vet(i)%></option>
                                    <%
                                    else
                                      'tp = "SG"
                                    %>
                                        <option value="<%=Vet(i)%>" tp="SG" style="background-color:#FFFFE0;color: #000;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=Vet(i)%></option>
                                    <%
                                    end if
                                  %>
                                    
                                  <%next%>
                    	      </select>
                	      </div>
                    </td>
                    
                    <td width="12%" align="center" style="font-size:15px; color: #fff;">
                        <b>ID da Planilha</b><br><%=CodOrcamento%>
                        
                    </td>
                    
                </tr>
            </table>
            
        </div>
        
       
        
        <div style="background-color:#fff;padding: 5px;width: 100%;align:center;height: 90%;margin: auto;">
        
              <!--PLANILHA-------------------------------------------------------------------------------------------------->
                  <%if Codorcamento <> "" then%>
                  
                        <table width="100%" height="10%" border="0">
                        	<tr>
                        		<td width="8%">
                        			<b>OBJETO : </b>
                        		</td>
                        		<td width="65%">
                        			<%=Replace(Descricao,"POLL","""")%>
                        		</td>
                        		<td width="27%" rowspan="2">
                        		    <div class="container">
                                    <label class="checkbox-inline" for="comTotaiscb">
                                       <input class="form-check-input" type="checkbox" name="comTotaiscb" id="comTotaiscb" <%if request("comtotais") = "true" then response.write(" checked") end if%> onclick="javascript: comTotais = document.getElementById('comTotaiscb').checked;preencheTotais(<%=codorcamento%>);">
                                       <b>Exibir Totais</b>
                                    </label>
                                          &nbsp;&nbsp;&nbsp;
                                    <label class="checkbox-inline" for="moverItenscb">
                                      <input class="form-check-input" type="checkbox" name="moverItenscb" id="moverItenscb">
                                      <b>Mover</b>
                                    </label>
                                          &nbsp;&nbsp;&nbsp;
                                    <label class="checkbox-inline" for="exibirInfo">
                                      <input class="form-check-input" type="checkbox" name="exibirInfo" id="exibirInfo">
                                      <b>Exibir Info</b>
                                    </label>
                                </div>
                                
                                <div align="center">
                                    <span class="badge badge-dark" id="TotalPlan" style="background-color: #FFFFA0;color: #000;font-size:14px;"></span>
                                </div>
                                
                               
                        		</td>
                        	</tr>
                        	<tr class="caixas2">
                        		<td>
                        			<b>I0 : </b>
                        		</td>
                        		<td>
                        			<%=Right(DataI0,2)&"/"&Left(DataI0,4)%>
                        		</td>
                        	</tr>
                        </table>
                        
                        
                        
                        
                        
                        
                        
                        <form name="fplan" id="fplan" method="post" action="plan_excluirservs.asp" onSubmit="return ExcluirSelec(this);">
                                
                                
                                <input type="hidden" name="codorcamento" value="<%=CodOrcamento%>">
                                
                                <!--USADA NA PAG DE EXCLUSÃO-->
                                <input type="hidden" name="praOnde" value="Planilha">
                                
                                <input type="hidden" name="origem2">
                                <input type="hidden" name="origemtipo">
                                <input type="hidden" name="origemgrupo">
                                <input type="hidden" name="origemsubgrupo">
                                <input type="hidden" name="origemservico">
                                
                                <%Session("FiltroPlan") = "&filtro=" & request.QueryString("filtro") & "&tipo=" & request.QueryString("tipo")%>
                                
                                <%if Len(request.QueryString("filtro")) > 0 then
                                		Select Case request.QueryString("tipo")
                                			Case "F"
                                				i = 2
                                			Case "G"
                                				i = 4
                                			Case "SG"
                                				i = 6
                                		end select%>
                                		
                                		<%'Session("FiltroPlan") = "&filtro=" & request.QueryString("filtro") & "&tipo=" & request.QueryString("tipo") & "&combofiltro=" & request.QueryString("combofiltro")%>
                                		
                                		<% if request.QueryString("filtro") = 000000 then %>
                                			 <% SQL = "EXECUTE pesPlanilha " & CodOrcamento & ",'%000000'"%>
                                		<% elseif request.QueryString("tipo") = "GM" then %>
                                		   <% SQL = "EXECUTE pesPlanilha " & CodOrcamento & ",'%00'"%> 
                                		<% else %>
                                			 <% SQL = "EXECUTE pesPlanilha " & CodOrcamento & ",'" & Left(request.QueryString("filtro"),i) &"%'"%>
                                		<% end if %>
                                		
                                <%else%>
                                	
                                		<%'Session("FiltroPlan") = ""%>
                                	
                                		<% SQL = "EXECUTE pesPlanilha " & CodOrcamento  & ",'%'"%>
                                		
                                <%end if%>
                                		
                                	<% Set RSPlan = CONN.Execute(SQL) %>
                                
                                
                                <%Response.Flush%>
                                
                                
                                <div data-spy="scroll" data-offset="0" id="tableScroll" style="width: 100%;height: 87%;overflow-y: scroll;" align="center">
                                
                                      <table class="table table-sm table-bordered" name="PLAN_TABELA" id="PLAN_TABELA" width="100%" CELLSPACING=0 align="center" style="BORDER: #000000 1px solid;">
                                            <tr style="background-color:#396da0; font-size:11px; color: #fff;">
                                                  <td width="1%" style="border-bottom: #000000 1px solid;font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size: 11px">&nbsp;
                                                	</td>
                                                	<td width="7%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                                		<b>ITEM</b
                                                	</td>
                                                	<td width="40%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                                		<b>ESPECIFICAÇÃO</b>
                                                	</td>
                                                	<td width="7%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                                		<b>Nº PREÇO</b>
                                                	</td>
                                                	<td width="4%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                                		<b>UNID.</b>
                                                	</td>
                                                	<td width="10%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                                		<b>QUANT.</b> &nbsp; <img src="img/Interrog.png" width="15px" class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" data-bs-animation="false" title="Coloque a quantidade e pressione Enter">
                                                	</td>
                                                	<td width="10%" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                                	
                                                	  <% if request.QueryString("tipo") = "GM" then%> 
                                                		      <b>GRUPO DE MERC.</b>
                                                		<% else %>
                                                		      <b>UNITÁRIO</b>
                                                		<% end if %>
                                                		
                                                	</td>	
                                                	<td width="10%" align="center" style="border-bottom: #000000 1px solid;border-right: #000000 1px solid;">
                                                		<b>TOTAL</b>
                                                	</td>
                                                	<td width="11%" align="center" style="border-bottom: #000000 1px solid;" colspan="2">
                                                		<b>FERRAMENTAS</b>
                                                	</td>
                                            </tr>
                                      
                                      <!---JULIO - 07/08/2006----------------------------------------------------------->
                                      	<%idgeral=0%>
                                      	
                                      	<%="<script>document.getElementById('Carregando').modal = 'show';</script>"%>
                                      	
                                      	<%While Not RSPlan.eof%>
                                      		<tr valign="middle" draggable="true" style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px" 
                                      		
                                      		  <%'Âncora%>
                                      			id="<%=Trim(RSPlan("codfrente"))%>"
                                      			
                                            <%if Right(RSPlan("codfrente"),6) = "000000" then%>
                                      				<%origemtipo = "F"%>
                                      				bgcolor="#00C0FA" 
                                      			<%elseif Right(RSPlan("codfrente"),4) = "0000" then%>
                                      				<%origemtipo = "G"%>
                                      				<%grupoatual = Left(RSPlan("codservico"),2)%>
                                      				
                                      				<%
                                              'Despeja o conteúdo do buffer
                                              Response.Flush
                                              %>
                                      				
                                      				bgcolor="#00EFFA"
                                      			<%elseif Right(RSPlan("codfrente"),2) = "00" then%>
                                      				<%origemtipo = "SG"%>
                                      				<%subgrupoatual = Left(RSPlan("codservico"),4)%>
                                      				bgcolor="#CAEFFA"
                                      			<%else%>
                                      				<%origemtipo = "S"%>
                                      				<%idgeral=idgeral+1%>
                                      				bgcolor="#FFFFFF"
                                      			<%end if%>
                                      		onclick="SelecQuant(this)" tipo="<%=origemtipo%>" idlinha="<%=idgeral%>"
                                          
                                                  class="dropzone" 
                                                  valor="<%=RSPlan("codfrente")%>" 
                                                  ot="<%=origemtipo%>" 
                                                  og="<%=Left(RSPlan("codservico"),2)%>" 
                                                  osg="<%=Left(RSPlan("codservico"),4)%>" 
                                                  os="<%=RSPlan("codservico")%>" 
                                                  
                                                  ondragstart="javascript:window.fplan.origem2.value=this.getAttribute('valor'); window.fplan.origemtipo.value=this.getAttribute('ot'); window.fplan.origemgrupo.value=this.getAttribute('og');window.fplan.origemsubgrupo.value=this.getAttribute('osg');window.fplan.origemservico.value=this.getAttribute('os');" 
                                                  
                                                  destino="<%=RSPlan("codfrente")%>"
                                                  co="<%=codorcamento%>"
                                                  td="<%=origemtipo%>"
                                                  grupodestino="<%=grupoatual%>"
                                                  subgrupodestino="<%=subgrupoatual%>"
                                                  
                                                  ondrop="mover2(this.getAttribute('destino'),this.getAttribute('co'),this.getAttribute('td'),this.getAttribute('grupodestino'),this.getAttribute('subgrupodestino'));"
                                                  
                                                  ondragenter="moverVerifica(this.getAttribute('destino'),this.getAttribute('co'),this.getAttribute('td'),this.getAttribute('grupodestino'),this.getAttribute('subgrupodestino'));"
                                          
                                          >
                                      		
                                      		
                                      		<!--EXCLUIR ITENS------------------------------------->
                                            
                                            <td id="PlanBR" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                              <input type="checkbox" style="zoom: 1.3;" title="Selecione os itens a serem excluídos" id="cb<%=RSPlan("codfrente")%>" name="cb<%=RSPlan("codfrente") & "_" & RSPlan("codservico")%>" onclick="javascript:selecionarGrupo(this)">
                                            </td>
                                            
                                      		<!--FIM EXCLUIR ITENS------------------------------------->
                                      			
                                      			
                                      			<td id="PlanBR" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;" codlinha="<%=RSPlan("codfrente")%>">
                                      				<%if origemtipo <> "S" then%>
                                      					 <a href="javascript:window.location.href = 'plan_planilha3.asp?codorcamento=<%=codorcamento%>&filtro=<%=RSPlan("codfrente")%>&tipo=<%=origemtipo%>&comtotais=' + document.getElementById('comTotaiscb').checked;" style="color:#000000;font-weight:500"><%=RSPlan("codfrente")%></a>
                                      				<%else%>
                                                  <%=RSPlan("codfrente")%>
                                      				<%end if%>
                                      			</td>
                                      			
                                      			<%if (Trim(RSPlan("codservico")) = "") or (ISNULL(RSPlan("codservico"))) then%>
                                      			  <!-- 
                                      			  <td id="PlanBR" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;cursor: hand" onclick="javascript:PosicionarDiv(this,'<%=origemtipo%>',<%=codorcamento%>,'<%=RSPlan("codfrente")%>',<%="'"&Replace(Replace(RSPlan("nome"),"'","¨"),"""","§")&"'"%>,true)"><u><%=RSPlan("nome")%></u></td>
                                      			  -->                                                                                                                                              
                                      			  
                                      			     <td id="PlanBR" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;cursor: hand" onclick='document.getElementById("origemtipoAltDescr").value="<%=origemtipo%>";document.getElementById("codfrenteAltDescr").value="<%=RSPlan("codfrente")%>";document.getElementById("descrAntiga").value="<%=RSPlan("nome")%>";document.getElementById("novaDescr").value="<%=RSPlan("nome")%>";$("#AltDescr").modal("show");'><u><%=RSPlan("nome")%></u></td>
                                      			     
                                      			<%else%>
                                      				<td id="PlanBR" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;" class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" data-bs-animation="false" title="<%=RSPlan("descricao")%>"><%=Replace(RSPlan("descricao"),"POLL","""")%></td>
                                                    
                                      			<%end if%>
                                      			
                                                 <%if RIGHT(RSPlan("codfrente"),2) = "00" then%>
                                                    <td>&nbsp;</td>
                                                 <%else%>
                                      			    <td id="PlanBR" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if RSPlan("regula") <> "" then %> <a href="download/regula/<%if DataI0 >= 202301 then %><%=DataI0%>/<% end if%><%=RSPlan("regula")%>.pdf" target="_blank"><%=RSPlan("codservico")%></a>  &nbsp; <a href="regulas_download.asp?<% ="arquivo=" & RSPlan("regula")%>&i0=<%=DataI0%>" data-toggle="tooltip" data-bs-placement="bottom" data-bs-animation="false" title="Download da regulamentação"> <img src="img/download.png" width="14px"> </a> <%else response.write RSPlan("codservico") end if%></td>
                                                 <%end if%>   
                                      			
                                      			<td id="PlanBR" align="center" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if Trim(RSPlan("nomeum")) <> "" then response.write RSPlan("nomeum") else response.write "&nbsp" end if%></td>
                                      			
                                      			<!--QUANTIDADE-->
                                      			<td id="PlanBR" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                                <%if Right(RSPlan("codfrente"),2) <> "00" then%>
                                                      <input type="text" id="<%=idgeral%>" size="12" onKeyUp="contacasas(event,this)" onfocus="this.select();" unm="<%=RSPlan("nomeum")%>" onKeyPress="return alteraquant(event,this,document.fplan.p<%=Trim(RSPlan("codfrente"))%>,document.fplan.t<%=Trim(RSPlan("codfrente"))%>,<%=codorcamento%>,<%=CDBL(RSPlan("codfrente"))%>)" style="text-align:right" codserv="<%=RSPlan("codservico")%>" name="quant<%=Trim(RSPlan("codservico"))%><%=CDBL(RSPlan("codfrente"))%>" value="<%if Trim(RSPlan("quant")) <> "" then response.write FormatNumber(RSPlan("quant"),2) end if%>" >
                                                <%else%>
                                                      &nbsp
                                                <%end if%>
                                            </td>
                                      			
                                      			<!--PREÇO UNIT.-->
                                      			
                                      			
                                 			     <td id="PlanBR" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"><%if (Trim(RSPlan("precounitario")) <> "") and (Request.QueryString("TipoPrint")=0) then %> <input type="text" value="<%=FormatNumber(RSPlan("precounitario"),2)%>" name="p<%=Trim(RSPlan("codfrente"))%>" style="text-align:right;border:none;" size="14" readonly> <% else response.write "&nbsp" end if%></td>
                                      			
                                      			<!--TOTAL-->
                                      			<td id="PlanBR" align="right" style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;">
                                      				<%if (Trim(RSPlan("total")) <> "") and (Request.QueryString("TipoPrint")=0) then %> 
                                        					<input type="text" value="<%=FormatNumber(RSPlan("total"),2)%>" name="t<%=Trim(RSPlan("codfrente"))%>" style="text-align:right;border:none;" size="14" readonly> 
                                      				<% else %> 
                                      					  &nbsp; 
                                      				<%end if%>
                                      			</td>
                                      
                                      
                                      
                                      
                                            
                                      			<td id="PlanB" align="center" style="border-bottom: #000000 1px solid;">
                                      				<%if Right(RSPlan("codfrente"),6) = "000000" then%>
                                                      
                                                      <!--------------
                                                      <img src="img\servicoDIRETOX.gif" style="cursor: hand" alt="Pesquisa e insere o serviço, juntamente com o seu grupo/subgrupo" border="0" onclick="javascript:findPosX(this);findPosY(this,1);PesqServ(<%=codorcamento%>,<%="'" & RSPlan("codfrente") & "'"%>,'','');">
                                                      &nbsp;&nbsp;
                                                      --------------->
                                                      
                                                      <img src="img\grupoY.gif" style="cursor: hand" alt="Inclusão de Grupo" border="0" onclick="javascript:findPosX(this);findPosY(this,1);preenchecombonivel(null,'G',null,this.parentNode.parentNode.rowIndex+1,<%=codorcamento%>,<%="'" & RSPlan("codfrente") & "'"%>,null,'nada','',null,null,null);">
                                                      &nbsp;
                                                      
                                              	
                                      				<%elseif Right(RSPlan("codfrente"),4) = "0000" then%>
                                      
                                                      <img src="img\subgrupoY.gif" style="cursor: hand" alt="Inclusão de Subgrupo" border="0" onclick="javascript:findPosX(this);findPosY(this,1);preenchecombonivel(<%="'" & RSPlan("codservico") & "'"%>,'SG',null,this.parentNode.parentNode.rowIndex+1,<%=codorcamento%>,<%="'" & RSPlan("codfrente") & "'"%>,null,'nada','',null,null,null);">
                                                      
                                                      &nbsp;&nbsp;
                                                      
                                      				<%elseif Right(RSPlan("codfrente"),2) = "00" then%>                                                                                                                                                                                                                                          
                                                                                                                                                                                                                                                                       
                                                                                                                                                                                                                                                                                                                                                       
                                                    <img src="img\servicoY.gif" style="cursor: hand" alt="Inclusão de Serviços" border="0" onclick="javascript:findPosX(this);findPosY(this,1);MontaLink2(<%="'" & RSPlan("codservico") & "'"%>,'S',<%=DataI0%>,this.parentNode.parentNode.rowIndex+1,<%=codorcamento%>,<%="'" & RSPlan("codfrente") & "'"%>,null,null,this);">
                                                      
                                                    &nbsp;&nbsp;
                                                    
                                            	<%end if%>
                                      				
                                      			</td>
                                      			
                                      			
                                      			<td id="PlanB" style="border-bottom: #000000 1px solid;" align="center" class="PlanB">
                                      			
                                      			   
                                      				<%if origemtipo = "F" then%>
                                      				
                                      					   <a href="orc_copiarfrente_sql.asp?codorcamento=<%=codorcamento%>&codfrente=<%=CDBL(Left(RSPlan("codfrente"),2))%>&Onde=PlanNova"><img src="img\cfrente.gif" border="0" width="15px" data-toggle="tooltip" data-bs-placement="left" data-bs-animation="false" title="Copiar Frente"></a>   
                                      				
                                              <%elseif origemtipo = "S" then%>
                                      				     
                                      					   <img src="img/Info.png" width="14px" class="popQuant" data-html="true" popItem="<%=RSPlan("codfrente")%>" style="cursor:hand;" data-toggle="pop" title="Informações" data-placement="left" data-content="x">
                                      				
                                      				<%else%>
                                      				
                                      				     &nbsp;   
                                                     
                                      				<%end if%>
                                      				
                                      				
                                      			</td>
                                      			
                                      			
                                      			
                                      		</tr>
                                      	<%  
                                      	RSPlan.MoveNext
                                      	Wend
                                      	%>
                                      	
                                      <!-------------------------------------------------------------------------------->
                                      
                                      </table>
                                
                                </div>
                                        
                        </form>
                        
                        
                        <div class="fixed-bottom" align="center" style="border-radius:10px;">
                            <table border="0" style="font-size:9px;font-family:Verdana, Arial, Helvetica, sans-serif;">
                                <tr>
                                    <td>
                                    	<b>LEGENDA</b> &nbsp;&nbsp;&nbsp;&nbsp;
                                        <!------------
                                    	<img src="img\servicoDIRETOX.gif" border="0"> Incluir Serviço (com grupo e subgrupo) &nbsp;
                                        -------------->
                                    	<img src="img\grupo.gif" border="0"> Incluir Grupo &nbsp;
                                    	<img src="img\subgrupo.gif" border="0"> Incluir Subgrupo &nbsp;
                                    	<img src="img\servico.gif" border="0"> Incluir Serviço &nbsp;
                                    	<img src="img\cfrente.gif" border="0" width="15px"> Copiar Frente &nbsp; 
                                        
                                        <!---------------
                                    	<img src="img\GM.gif" border="0"> Grupo de Mercadorias (Vazio) &nbsp;
                                    	<img src="img\GM2.gif" border="0"> Grupo de Mercadorias &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                        ----------------->
                                    </td>
                                </tr>
                            </table>
                            
                            <br>
                            
                        </div>
                        
                        <br>
                        
                        
                        <div id="div1" style="position: absolute;">
                            <table border="0" cellpadding="0" cellspacing="0" width="550">
                                <tr>
                                    <td width="72%">
                                    <input type="text" size="62" maxlength="40" name="campoalteradescr" value="" tc="" co="" cf="" onkeyup="javascript:alterardescr(event,window.campoalteradescr.tc,window.campoalteradescr.co,window.campoalteradescr.cf,window.campoalteradescr.value)">
                                    </td>
                                    <td width="14%" align="center" style="cursor:hand;" bgcolor="#00FF00" onclick="javascript:alterardescr(event,window.campoalteradescr.tc,window.campoalteradescr.co,window.campoalteradescr.cf,window.campoalteradescr.value)">
                                    <b>ALTERAR</b>
                                    </td>
                                    <td width="14%" align="center" style="cursor:hand;" bgcolor="#FF0000" onclick="javascript:PosicionarDiv(this,'','','','',false)">
                                    <b>CANCELAR</b>
                                    </td>
                                </tr>
                            </table>
                        </div>
                        
                        <!-----------------AJAX INÍCIO--------------------->
                        
                                                                             
                        <div id="divComboNivel"  style="background-color: #FFFFFF;width: 690px;height: 345px;overflow: auto;position: absolute;border-style:solid;border-width:4px;border-color:#000;-webkit-border-radius:10px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: left;">
                               
                        </div>
                        
                        <div id="divMenu"  style="background-color: #FFFFFF;width: 95px;height: 115px;overflow: auto;position: absolute;border-style:solid;border-width:4px;border-color:#000;-webkit-border-radius:10px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: left;">
                               
                        </div>
                        
                        <div id="divGM"  style="background-color: #FFFFFF;width: 400px;height: 300px;overflow: auto;position: absolute;border-style:solid;border-width:4px;border-color:#000;-webkit-border-radius:10px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: left;">
                        
                        </div>
                        
                        <div id="divPS"  style="background-color: #FFFFFF;width: 550px;height: 380px;overflow: auto;position: absolute;border-style:solid;border-width:4px;border-color:#000;-webkit-border-radius:10px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: left;">
                               
                        </div>
                        
                        <div id="divServ"  style="background-color: #FFFFFF;width: 700;height: 120;overflow: auto;position: absolute;border-style:solid;border-width:thin;border-color:#FF0000">
       
                        </div>
                        
                        <div id="divTotais">
                              <table id="listaTotais">
                                  
                              </table>
                        </div>
                        
                        <div id="popover-content">
                            
                        </div>
                        
                        <div id="msgMover" class="alert alert-warning" role="alert" style="position:fixed;top: 0px;left: 0px;width: 100%;z-index:9999;border-radius:0px">
                            
                        </div>
                        
                        
                        <div id="msgMoverErro" class="alert alert-danger" role="alert" style="position:fixed;top: 0px;left: 0px;width: 100%;z-index:9999;border-radius:0px">
                            <span id="msgMoverErroConteudo">
                                
                            </span> &nbsp;&nbsp;
                            <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='document.getElementById("msgMoverErro").style.display = "none"'>
                              <span aria-hidden="true">X</span>
                            </button>
                        </div>
                        
                        
                        <!-----------------AJAX FIM------------------------>
                        
                        
                  <%end if%>
          <!--FIM DA PLANILHA---------------------------------------------------------------------------------------------->
        
        </div>
        
    </div>


<%Session("VoltarPlan") = "plan_planilha3.asp?codorcamento=" & Codorcamento & "&filtro=" & request("filtro") & "&tipo=" & request("tipo")%>


<!--MSG MOVER------------------------------------------------------------------------------------------------->
<%if request("msg") = "1" then%>
	<script>
		alert("O serviço selecionado já existe no destino!")
	</script>
<%end if%>

<%if request("msg") = "2" then%>
	<script>
		alert("Destino inválido!")
	</script>
<%end if%>
<!--FIM MSG MOVER--------------------------------------------------------------------------------------------->



<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/DataAtual.inc"-->
<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/ConverteValor.inc"-->
<!-------------------------------------------------------------------------------------------------->







</body>

<!-----------
<HEAD>

<META HTTP-EQUIV="PRAGMA" CONTENT="NO-CACHE">

</HEAD>
------------->

</html>
