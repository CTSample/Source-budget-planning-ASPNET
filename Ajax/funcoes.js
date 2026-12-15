function ajax() {
};
ajax.prototype.iniciar = function() {

    try{
        this.xmlhttp = new XMLHttpRequest();
    }catch(ee){
        try{
            this.xmlhttp = new ActiveXObject("Msxml2.XMLHTTP");
        }catch(e){
            try{
                this.xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
            }catch(E){
                this.xmlhttp = false;
            }
        }
    }
    return true;
}

ajax.prototype.ocupado = function() {
    estadoAtual = this.xmlhttp.readyState;
    return (estadoAtual && (estadoAtual < 4));
}

ajax.prototype.processa = function() {
    if (this.xmlhttp.readyState == 4 && this.xmlhttp.status == 200) {
        return true;
    }
}

ajax.prototype.enviar = function(url, metodo, modo) {
    if (!this.xmlhttp) {
        this.iniciar();
    }
    if (!this.ocupado()) {
        if(metodo == "GET") {
            this.xmlhttp.open("GET", url, modo);
            this.xmlhttp.send(null);
        } else {        
            this.xmlhttp.open("POST", url, modo);
            this.xmlhttp.setRequestHeader("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
            this.xmlhttp.setRequestHeader("Cache-Control", "no-store, no-cache, must-revalidate");
            this.xmlhttp.setRequestHeader("Cache-Control", "post-check=0, pre-check=0");
            this.xmlhttp.setRequestHeader("Pragma", "no-cache");
            this.xmlhttp.send(url);
        }    

        if (this.processa) {
        //    return unescape(this.xmlhttp.responseText.replace(/+/g," "));
            return unescape();
        }
    }
    return false;
}

function add(npreco, valor,tp) {
	banco = window.se_i0.apelido.value;
	i0 = window.se_i0.i0.value;

	//alert(npreco+" - "+banco+" - "+valor+" - "+i0+" - "+Date());

    //campo = document.getElementById('nome').value; //recupera primeiro campo
    //ecampo = escape(campo); //"escapa" primeiro campo
    //campod = document.getElementById('sobrenome').value; //recupera segundo campo
    //ecampod = escape(campod);//"escapa" segundo campo
    xmlhttp = new ajax();
    xmlhttp.enviar("se_preco_sql.asp?banco=" + banco + "&npreco=" + npreco + "&i0=" + i0 + "&valor=" + valor + "&tp=" + tp, "POST", false); //manda adicionar

    //addrow(id); //adiciona a linha com os campos
    //campo.value = ""; //limpa o campo 1
    //campod.value = ""; //limpa o campo2
}

function atualiza(npreco,valor,qual) {
	banco = window.se_i0.apelido.value;

    xmlhttp = new ajax();
    xmlhttp.enviar("se_atualiza_sql.asp?banco=" + banco + "&npreco=" + npreco + "&valor=" + valor + "&qual=" + qual, "POST", false);
}

function updateSE(codorcamento,npreco,valor,qual) {
	    var d = new Date();
				
	    xmlhttp = new ajax();
	    xmlhttp.enviar("orc_servicoespecial_sql.asp?Tipo=USE&codorcamento=" + codorcamento + "&CodServicoEspecial=" + npreco + "&valor=" + valor + "&qual=" + qual + "&dt="+d.getTime(), "POST", false);
}


function excluirLicitt(codLicitante) {
    
	    var d = new Date();
				
	    xmlhttp = new ajax();
	    xmlhttp.enviar("sysorc_exc_licitante_salva.asp?codLicitante=" + codLicitante + "&dt="+d.getTime(), "POST", false);
}


function exportaLicitt(codLicita,codLicitante) {
    
	    var d = new Date();
				
	    xmlhttp = new ajax();
	    xmlhttp.enviar("sysorc_exportalic_XLS.asp?codLicita=" + codLicita + "&codLicitante=" + codLicitante + "&dt="+d.getTime(), "POST", false);
}


function alteraQuant(cs,co,cf,coef) {
    		
	    var d = new Date();
		//alert(cs);		
	    xmlhttp = new ajax();
	    xmlhttp.enviar("plan_salvaquant.asp?cs="+cs.substring(1,9)+"&co="+co+"&cf="+cf+"&coef="+coef + "&dt="+d.getTime(), "POST", false);
}


function IncG() {
    		
	    var d = new Date();
				
	    xmlhttp = new ajax();
	    xmlhttp.enviar("teste.asp", "POST", false);
}


function apagar_servico(npreco) {
	banco = window.se_i0.apelido.value;

    xmlhttp = new ajax();
    xmlhttp.enviar("se_atualiza_sql.asp?banco=" + banco + "&npreco=" + npreco + "&qual=apagar_servico", "POST", false);
	
    location.reload(true);
}

function Criar_Comp(npreco,LSB,LDI,Taxaadm) {
    banco = window.se_i0.apelido.value;
	
    xmlhttp = new ajax();
    xmlhttp.enviar("se_atualiza_sql.asp?banco=" + banco + "&npreco=" + npreco + "&qual=composic", "POST", false);
	
    location.reload(true);
//alert("se_composicoes.asp?CodServicoEspecial="+ npreco +"&apelido="+ banco +"&LSB="+ LSB +"&LDI="+ LDI +"&Taxaadm="+ Taxaadm);
    window.open("se_composicoes.asp?CodServicoEspecial="+ npreco +"&apelido="+ banco +"&LSB="+ LSB +"&LDI="+ LDI +"&Taxaadm="+ Taxaadm);

}

function atualizakjhgyugfty(npreco,valor,qual) {
	banco = window.se_i0.Apelido.value;

    xmlhttp = new ajax();
    xmlhttp.enviar("se_atualiza_sql.asp?banco=" + banco + "&npreco=" + npreco + "&valor=" + valor + "&qual=" + qual, "POST", false);
}

function listaacesso(nivel,unidade,usuario,opc) {
    banco = window.Apelido.value;

    xmlhttp = new ajax();
    xmlhttp.enviar("se_listaacesso_sql.asp?banco=" + banco +"&nivel=" + nivel + "&opc=" + opc + "&unidade=" + unidade + "&usuario=" + usuario, "POST", false);
//window.location = "se_listaacesso_sql.asp?banco=" + banco +"&nivel=" + nivel + "&unidade=" + unidade + "&usuario=" + usuario;
}

function MudaStatus(obj,aprovado){
	//document.getElementById('insu_pendentes').rows[i].cells[0].innerHTML
	//parentNode.rowIndex
	//document.getElementById('insu_pendentes').rows[rowIndex].cells[0].innerHTML;
	//alert(obj.parentNode.rowIndex);
	
	if (aprovado){
		document.getElementById('insu_pendentes').rows[obj.parentNode.rowIndex].cells[4].innerHTML = "<img src='img/status_vermelho.gif'>";
	}
	else{
		document.getElementById('insu_pendentes').rows[obj.parentNode.rowIndex].cells[4].innerHTML = "<img src='img/status_verde.gif'>"
	}

}

function Aprova(codinsumo,i0,obj,aprovado){
	var aaa = createXMLHTTP();
	var d = new Date();
	
        aaa.open("get", "ajax/aprov_bancoinsu_sql.asp?codinsumo="+ codinsumo +"&aprovado="+ aprovado +"&i0="+ i0 +"&dt="+d.getTime(), false); 
	
        aaa.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

        aaa.onreadystatechange=function(){
                          if (aaa.readyState==4){
		
			MudaStatus(obj,aprovado);
		//RetornaServ(cs,cf,co,cun,linha,nivel,tipo);
		
		//servAtual++;
		//is_linha++;

		//if (aaa.status==200){
			//if(servAtual<servs.length)setTimeout("insRows()",10);
		//}

	//Coloca o conteúdo da consulta na DIV da planilha
              // document.all.divComboNivel.innerHTML = comboNivel.responseText;
		}}

                 aaa.send(codinsumo);                
}


function PosicionarListaUsuarios(e, visivel, campo){  
      var conteudo = document.getElementById("Usuarios");
      if (visivel){
        var banco = document.getElementById('bancos').rows[campo.parentNode.rowIndex].cells[1].innerHTML;
        
        window.Apelido.value = banco; 
            
        getListaAcesso("SE",banco);
        
        conteudo.style.top  = e.y;
        conteudo.style.left = e.x+40;
        conteudo.style.display = "block";
        
        document.getElementById('tab').rows[0].cells[0].innerHTML = "&nbsp;&nbsp;<b>Banco " + banco + "</b><br>"; 
        
      }
      else{
        conteudo.style.display = "none";
      }
    }
    
var request = null;

function createRequest(){ 
	try {
		request = new XMLHttpRequest();
	} catch (trymicrosoft) {
		try {
			request = new ActiveXObject("Msxml2.XMLHTTP");
		} catch (othermicrosoft) {
			try {
				request = new ActiveXObject("Microsoft.XMLHTTP");
			} catch (failed) {
				request = null;
			}
		}
	}

	if (request == null) {
		alert("Erro ao criar o objeto de solicitação!")
	}
}

function getListaAcesso(Modulo,Banco) {
  var now = new Date(); 
  
  AlternarAcesso(false,true);
 
  createRequest();  
  //var url = "se_ListaAcesso.asp?modulo="+ Modulo +"&banco="+ Banco +"&difer="+now.getSeconds();  
  var url = "se_ListaAcesso.asp?modulo="+ Modulo +"&banco="+ Banco +"&difer="+now;
        
  request.onreadystatechange = updatePage;
  request.open("GET", url, true);
  request.send();
}

function updatePage(){
  if (request.readyState == 4 && request.status==200){
     document.getElementById("listaacesso").innerHTML = request.responseText;
     
     AlternarAcesso(false,false);
  }
}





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
}

function findPosY(obj)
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

  PosY = curtop;
	return curtop;
}

function PosicionarComp(e,visivel, campo){  
      var conteudo = document.getElementById("comp");

      //alert(document.getElementById('tab').rows[campo.parentNode.rowIndex].cells[0].innerHTML);
		
      if (visivel){
        //var serv = document.getElementById('tab').rows[campo.parentNode.rowIndex].cells[0].innerHTML;
        var serv = document.getElementById('tab').rows[campo.parentNode.rowIndex].cells[0].codservico;
        var descrserv = document.getElementById('tab').rows[campo.parentNode.rowIndex].cells[1].innerHTML;
        //var revserv = document.getElementById('tab').rows[campo.parentNode.rowIndex].cells[4].innerHTML;	

        //conteudo.style.top  = e.y;
        //conteudo.style.left = e.x;
        conteudo.style.left = findPosX(campo)+80;
        conteudo.style.top = findPosY(campo);
        conteudo.style.display = "block";

       // getComp(serv,descrserv,revserv);
          getComp(serv,descrserv);

      }
      else{
        conteudo.style.display = "none";
      }
}


//function getComp(serv,descrserv,revserv) {
function getComp(serv,descrserv) {
  var now = new Date(); 
  
  createRequest();  

  //var url = "Ajax/comp.asp?codservico="+ serv +"&descrservico="+ descrserv +"&revservico="+ revserv +"&difer="+now;
    var url = "Ajax/comp.asp?codservico="+ serv +"&descrservico="+ descrserv +"&difer="+now;
        
  request.onreadystatechange = updatePageComp;
  request.open("GET", url, true);
  request.send();
}

function updatePageComp(){
  if (request.readyState == 4 && request.status==200){
	
     document.getElementById("comp").innerHTML = request.responseText;
     
     //AlternarAcesso(false,false);
  }
}