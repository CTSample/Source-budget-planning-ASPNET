<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->

<html>
<head>

<title>Planilha de orçamentos</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>
<script language="javascript" src="Ajax/ajax.js"></script>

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

#Carregando {
z-index: 2001;
}

input:invalid+span:after {
  content: 'B';
  padding-left: 5px;
}

input:valid+span:after {
  content: 'A';
  padding-left: 5px;
}

</style>

<script LANGUAGE="javascript">


jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
  
  var percErro1 = document.getElementById("percErro1");
  var percErro2 = document.getElementById("percErro2");
  var percErro3 = document.getElementById("percErro3");
  var btnCadPerc = document.getElementById("btnCadPerc");
  
  percErro1.style.display = "none";
  percErro2.style.display = "none";
  percErro3.style.display = "none";
  btnCadPerc.style.display = "none";
});


//---------------------------------------------------------------------------------------------------


$(window).on("load", function(){
    var locModal = document.getElementById("Carregando");
    locModal.style.display = "none";
});


//---------------------------------------------------------------------------------------------------

function Carregando(){

        //Modal de carregamento. Coloquei assim pq dava erro no carregamento.
        var locModal = document.getElementById("Carregando");
        
        locModal.style.backgroundColor = 'rgba(0,0,0,0.5)';
        locModal.style.display = "block";
        locModal.style.paddingRight = "17px";
        locModal.className="modal fade show"; 
        
}


//---------------------------------------------------------------------------------------------------


//$(window).on('load', function () {
//    mudaOpcao();
//})

//---------------------------------------------------------------------------------------------------


$(document).on('hide.bs.modal','#modalPPerc', function () {
  var percErro1 = document.getElementById("percErro1");
  percErro1.style.display = "none";
})


//---------------------------------------------------------------------------------------------------




//---------------------------------------------------------------------------------------------------


function verificaPerc(){
    var pTotal = 0;
    var percErro1 = document.getElementById("percErro1");
    var percErro2 = document.getElementById("percErro2");
    var percErro3 = document.getElementById("percErro3");
    var btnCadPerc = document.getElementById("btnCadPerc");
    var atencao = false;
    var erro3 = false;
    
    $(".vPerc").each(
        function() {
            if (this.value){
                pTotal = parseFloat(pTotal) + parseFloat(this.value);
                if (parseFloat(this.value) < 1){
                    atencao = true;    
                }
            } else { erro3 = true; }
        }
    );
    
    if (pTotal > 100) {
        percErro1.style.display = "block";
    }else{
        percErro1.style.display = "none";
    }
    
    if (atencao) {
        percErro2.style.display = "block";
    }else{
        percErro2.style.display = "none";
    }
    
    if (erro3) {
        percErro3.style.display = "block";
    }else{
        percErro3.style.display = "none";
    }
    
    if ((erro3) || (pTotal > 100)) {
        btnCadPerc.style.display = "none";
    } else {
        btnCadPerc.style.display = "block";
    }
}


//---------------------------------------------------------------------------------------------------


function telaPerc(){
    tempo = document.getElementById("tempo").value;
    tabPerc = document.getElementById("tabPerc");
    ano = new Date().getFullYear()-1;
    
    
    for (i = 0 ; i <= tabPerc.rows.length ; i++){ 
        tabPerc.removeChild(tabPerc.firstChild);
    }
    
    if (tempo > 1){
    
        var x=tabPerc.insertRow(0);
        var w=x.insertCell(0);
        var y=x.insertCell(1);
        w.style.width = '50%';
        y.style.width = '50%';
        
        w.style.textAlign = "center";
        y.style.textAlign = "center";
        
        w.style.borderBottomStyle = "solid";
        w.style.borderBottomWidth = "1px";
        y.style.borderBottomStyle = "solid";
        y.style.borderBottomWidth = "1px";
        
        w.innerHTML = "<b>Ano</b>";
        y.innerHTML = "<b>%</b>";
        
        for (i = 1 ; i <= tempo ; i++){
            x=tabPerc.insertRow(i);
            w=x.insertCell(0);
            y=x.insertCell(1);
            
            w.style.textAlign = "center";
            y.style.textAlign = "center";
            
            w.style.borderBottomStyle = "solid";
            w.style.borderBottomWidth = "1px";
            y.style.borderBottomStyle = "solid";
            y.style.borderBottomWidth = "1px";
            
            w.innerHTML = parseInt(ano+i);
            if (i < tempo){
                y.innerHTML = "<input align='center' name='p"+ i +"' class='vPerc' type='number' value='0.001' min='0.001' max='100' step='0.001' onkeyup='verificaPerc();' onchange='verificaPerc();' required>";
            } else {y.innerHTML = "*"}
        }
        
        $("#modalPPerc").modal("show");
    
    } else {
        alert("Não é possível preencher percentuais para apenas 1 ano.");
    }
}


//---------------------------------------------------------------------------------------------------


function validaparam(object_value,allowed)
{
   vpos = allowed;
   var z;
   z = object_value.length;
   if (isNaN(object_value.length)){
    z = 1;
   }
   for (x = 0 ; x < z ; x++){
      y = String(object_value);
      tam = y.length;
      tam1 = vpos.length;
      pres = 0
      for (p = 0 ; p < tam ; p++)
      {
         pedaco = y.substring(p,p + 1)
         for (u = 0 ; u < tam1 ; u++)
         {
           pedaco1 = vpos.substring(u,u + 1)
           if (pedaco == pedaco1)
           {
             pres++
           }
         }
      }
      if (pres != tam)  
      { 
        return false;
        break;
      }
   }
   return true;
}


//---------------------------------------------------------------------------------------------------

//Tela com os usuários da unidade
function Usuarios(codun)
{

    if (codun != "") {
        var u = createXMLHTTP();
        
    		document.all.divUsuarios.innerHTML = "<img src='img/loading.gif' border='0' width='90'>";
    	 
                   u.open("post", "Ajax/usuarios_lista.asp?codun="+codun, true); 
    
                   u.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    
                   u.onreadystatechange=function(){
                              if (u.readyState==4){
    
                                	//Coloca o conteúdo da consulta na DIV da planilha
                                		document.all.divUsuarios.innerHTML = u.responseText;
    
                                    PDivUsuarios(true);
                                    	
                              }
                  }
    
                                u.send(codun);
    }
}

//---------------------------------------------------------------------------------------------------

function PDivUsuarios(visivel){
      var conteudo = document.getElementById("divUsuarios");
      if (visivel){
        conteudo.style.left = PosX+20;
        conteudo.style.top  = PosY+5;

        conteudo.style.display = "block";
      }
      else{
        conteudo.style.display = "none";
      }
    }
    
//---------------------------------------------------------------------------------------------------


function valida(t,u)
{
 //if(r=="")
 //{
 //  alert('Campo número é Obrigatório');
 //  return false;
 //}
 //if(v=="")
 //{
 //  alert('Campo título é Obrigatório');
 //  return false;
 //}
 //if(tempo=="")
 //{
//	alert('Campo Tempo é Obrigatório');
//   return false;    
 //}
 //if(s=="")
 //{
//	alert('Campo Mes/Ano Proposta é Obrigatório');
//   return false;    
 //}
 if(t=="")
 {
  alert('Campo Mes/Ano Contratação obrigatório');
   return false;
 }
 if(u=="")
 {
  alert('Campo Indice é Obrigatório');
   return false;
 }
 
 //if (document.form.mesanoproposta.value != ""){
//		var data = document.form.mesanoproposta.value.split("/");
//		if (isNaN(data[0]) == true || isNaN(data[1]) == true || data[0] > 12 || data[1] < 2000){
//			alert("Mês/Ano Proposta inválido!!")
//			document.form.mesanoproposta.focus();
//			return false;
//		}
//  }
  
  if (document.form.mesanolicitacao.value != ""){
		var data = document.form.mesanolicitacao.value.split("/");
		if (isNaN(data[0]) == true || isNaN(data[1]) == true || data[0] > 12 || data[1] < 2000){
			alert("Mês/Ano Contratação inválido!!")
			document.form.mesanolicitacao.focus();
			return false;
		}
  }
 
 
return true;
} 
function validaI()
{
 //if (!validaparam(document.form.numero.value,'0123456789/\-.'))
 //{
 // alert('Número de Licitação Inválido !'); 
 // return false;
 //}
 //if (!validaparam(document.form.mesanoproposta.value,'0123456789/\-'))
 //{
 // alert('Mês/Ano proposta Inválidos !'); 
 // return false;
 //}
 //if (document.form.mesanoproposta.value.length<5)
 //{
 // alert('Mês/Ano proposta Inválidos !'); 
 // return false;
 //}
 if (!validaparam(document.form.mesanolicitacao.value,'0123456789/\-'))
 {
  alert('Mês/Ano Contratação Inválido !'); 
  return false;
 }
 if (document.form.mesanolicitacao.value.length<5)
 {
  alert('Mês/Ano Contratação Inválido !'); 
  return false;
 }
 if (!validaparam(document.form.indice.value,'0123456789,.'))
 {
  alert('Índice Inválido !'); 
  return false;
 }
return true
}

function envia(onde)
{
 Carregando();
    
 if (onde == "aquimesmo"){
 	document.form.action = "sysorc_cad_licitacao.asp";
	document.form.submit();
	}
 else
 {	

   var divSegue = document.getElementById("divSegue");
   divSegue.style.display = "none";
    
 document.form.action = "sysorc_cad_licitacao_salva.asp"
 	//if (valida(document.form.numero.value,document.form.mesanoproposta.value,document.form.mesanolicitacao.value,document.form.indice.value))
  if (valida(document.form.mesanolicitacao.value,document.form.indice.value))
 	{
  		if (validaI())
		  {
		    document.form.submit(); 
		  }
	 }
 }
}

function Formatamesano(e,campo){
	var codigo;
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}

	if ((codigo < 48) || (codigo > 57)) return false;

	if (campo.value.length == 2)
		campo.value += "/";
}

function NumLicit(e,campo)
{
var codigo2;
//Seleciona opção correta para o browser, Netscape (which) ou IE (keyCode)
if (window.Event){ 
codigo2 = e.which;
}
else{
codigo2 = e.keyCode;
}
if (codigo2 < 48 || codigo2 > 57){
return false;
}
//Variável recebe o valor do campo e concatena número digitado
var valor = campo.value;
valor += String.fromCharCode(codigo2);

//Apaga a / e os pontos
var s1="";
for(i=0;i<valor.length;i++){
if (!(isNaN(valor.charAt(i)))){
s1 += valor.charAt(i);}
}
valor = s1;

//Retira os zeros da esquerda
for(i=0;(i<valor.length) && (valor.charAt(i) == 0);i++);
	valor = valor.substring(i,valor.length);

if (valor.length == 9){
	return false;
}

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

valor += "/" + part2;
}

valor = valor.substring(0,valor.length-1);

//Devolve o valor ao campo
campo.value = valor;
}

function SoNum(e)
{
	var codigo;
	//Seleciona opção correta para o browser, Netscape (which) ou IE (keyCode)
	if (window.Event){ 
		codigo = e.which;
	}
	else{
		codigo = e.keyCode;
	}
	
	if (codigo < 48 || codigo > 57){
		return false;}
}

function TitPlan(index)
{
	document.form.titulo.value = document.form.CodOrcamento.options[index].title.replace(/POLL/gi,'"');
	document.form.mesanolicitacao.value = document.form.CodOrcamento.options[index].getAttribute("i0");
}

function PosicionarDiv(visivel){  
  //var conteudo = document.getElementById("div1");
  var divDepura = document.getElementById("divDepura");
  
  if (visivel){
    //conteudo.style.display = "block";
    Carregando();
    divDepura.style.display = "none";
  }
  else{
    //conteudo.style.display = "none";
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

function DivHelp(visivel,campo){
    var conteudo = document.getElementById("divHelp");
    
    if (visivel){
        conteudo.style.display = "block";
        conteudo.style.left = findPosX(campo)+10;
        conteudo.style.top = findPosY(campo)+7;
    }
    else{
        conteudo.style.display = "none";
    }
}

</script>
</head>

<body>

    <%Session("menu") = "Lic"%>
    <!--#include file="_menu.asp"-->
    
   <!------------- 
    <div id="div1" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
        <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
          <tr>
            <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
            <td>&nbsp;<i>Aguarde...</i></td>
          </tr>
        </table>                            
    </div>
    --------------->
    
    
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
    
    <script>Carregando();</script>


    <div style="background-color:#fff;width: 50%;align:center;height: 80%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Contratações - Cadastro de Nova Contratação
        </div>
        
        
        <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">



              <form name="form" method="post" action="sysorc_cad_licitacao_salva.asp">
                    <!-- Modal -Percentuais-->
                    <div class="modal fade" id="modalPPerc" tabindex="-1" role="dialog" aria-labelledby="modalPPerc" aria-hidden="true">
                      <div class="modal-dialog modal-md" role="document">
                        <div class="modal-content">
                          <div class="modal-header">
                            <h5 class="modal-title" id="modalPPercLabel">Preencher percentuais</h5>
                            <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#modalPPerc").modal("hide");'>
                              <span aria-hidden="true">X</span>
                            </button>
                          </div>
                          
                          <div> 
                              <table width="60%" align="center" id="tabPerc">   
                              </table>   
                          </div>
                          
                          <br>
                          
                          <div class="alert alert-info" role="alert">
                              * O último ano será preenchido com a diferença entre a quantidade do item e a soma dos anos anteriores.
                          </div>
                          
                          <div class="alert alert-danger" role="alert" id="percErro1">
                              A soma dos percentuais não pode exceder 100%!
                          </div>
                          
                          <div class="alert alert-danger" role="alert" id="percErro3">
                              Todos os campos devem ser preenchidos!
                          </div>
                          
                          <div class="alert alert-warning" role="alert" id="percErro2">
                              Atenção! Quantidades muitos baixas podem inviabilizar a atualização dos valores no SiiS.
                          </div>
                          
                          <div class="modal-footer">
                              <button type="button" id="btnCadPerc" class="btn btn-success" onclick="javascript:envia('outro');">
                    					   Cadastrar Contratação
                              </button>
                              <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#modalPPerc").modal("hide");'>Cancelar</button>
                          </div>
                
                         </div>
                      </div>
                    </div>
              
                		<table width="100%" border="0" bordercolor="#000099" height="73">
                    		<tr> 
                    			<td align="center">
                            
                    			<table width="95%" border="0">
                                
                            
                                
                            
                        		<tr height="30px" valign="bottom"> 
                   					<td colspan="2">
                                        <b>Mês/Ano Contratação:</b>
                                    </td>
                        		</tr>
                    				
                				<tr height="30px"> 
                  					<td colspan="2"> 
                  						<input type="text" name="mesanolicitacao" maxlength="7" size="15" value="<%=request("mesanolicitacao")%>" readonly>(i0 da planilha)
                  					</td>
                				</tr>
                    				
                  				<tr height="30px" valign="bottom">
                    				<td width="50%"><b>
                                        Contratação de:</b>
                                    </td> 
                          			<td width="50%">
                                        <b>UN Autorizada:</b>
                                    </td>
                        		</tr>
                    				
                        				<tr height="30px"> 
                          					<td width="50%">
                            						<% SQL = "EXECUTE lisTipoOrcamento" %>
                            						<% Set RS = CONN.Execute(SQL) %>
                            						<% If not RS.EOF Then %>
                            						
                                						<select name="CodTipoOrcamento" onChange="JavaScript:envia('aquimesmo');">
                                						
                                  							<% Do While not RS.Eof %>
                                      								<option value="<% =RS.Fields("CodTipoOrcamento") %>" <%if CInt(RS.Fields("CodTipoOrcamento")) = CInt(request("CodTipoOrcamento")) then response.Write(" selected") end if%>>
                                      									<% =left(RS.Fields("Nome"),30) %>
                                      								</option>
                                  								<% RS.MoveNext %>
                                  							<% Loop %>
                                							
                                						</select>
                                						
                                						<% Else %>
                                						
                                							 Nenhum registro foi encontrado.
                                							 
                            						<% End If %>
                          					</td>
                        
                              				<!------------------------------------>
                              						<%
                              						sql = "select codun,codigo as Nome from unidadenegocio where codun IN (select codun from usuario where codgrupousuario=3) order by codigo"
                              						Set RSUN = Conn.Execute(sql)
                              						%>
                              				<!------------------------------------>	
                              				
                              			<td width="50%">
                                				<select name="UNAutoriz">
                                				
                                    					<option value="0"></option>
                                    					<%
                                    					
                                    					RSUN.MoveFirst
                                    					
                                    					Do While not RSUN.EOF
                                    					%>
                                        					<option value="<% = RSUN("CodUN") %>" <%if CInt(Request("UNAutoriz")) = RSUN("CodUN")then%> selected<%end if%>>
                                        					  <% = RSUN("Nome") %>
                                        					</option>
                                    					<%
                                    					 RSUN.MoveNext
                                    					 Loop
                                    					 
                                    					 RSUN.Close 
                                    					%>
                                					
                                				</select>
                                				
                                				<img src="img/Interrog.png" width="20px" style="cursor: hand" onmouseover="javascript:findPosX(this);findPosY(this);Usuarios(document.form.UNAutoriz.value);" onMouseOut="javascript:PDivUsuarios(false);">
                                				
                                				<input type="hidden" name="indice" maxlength="50" size="15" value="1">
                              			</td>
                        		    </tr>
                    		
                    		    
                            		<tr height="30px" valign="bottom">
                              			<td colspan="2">
                              			   <!----------------------------------------------------------------------------
                              				<p><font face="Arial, Helvetica, sans-serif" size="2" color="#FF0000"><b>Atenção : A lista abaixo contempla as planilhas DESTA UN e as planilhas cujo campo "Unidade Resp. pela Contratação", no cadastro de planilhas, corresponderem a esta UN.</b></font> 
                              				</p>
                              				------------------------------------------------------------------------------->
                              				
                              				<b>Escolha o nome da planilha de orçamento associada a esta contratação.</b>
                              				
                              			</td>
                            		</tr>
                    		
                    		<%if Trim(request("CodTipoOrcamento")) = "" then
                    		
                    		      	%><script>envia('aquimesmo');</script><%
                    			
                    		  else
                    		  
                    		%>               
                    		
                    		
                        				<% SQL = "EXECUTE pesOrcamentos2Hana "& session("CodUn") &"," & request("CodTipoOrcamento") '& "," & request("Une")%>
                        				<% Set RSLista = CONN.Execute(SQL) %>
                                
                        				<% If not RSLista.EOF Then %>
                                        <% 
                                            cororcamento = RSLista.Fields("CodOrcamento")
                                            PerdasUsuario = RSLista.Fields("PerdasUsuario")
                                            codtipoorcamento = RSLista.Fields("codtipoorcamento")
                                        %>
                                        
                                        <tr height="30px">
                        			               <td colspan="2">
                                        
                                            				<select name="CodOrcamento" style="font-size:15px" onChange="javascript:envia('aquimesmo');">
                                                					<% Do While not RSLista.Eof %>
                                                
                                                                <%
                                                                    if (Clng(request("CodOrcamento")) = RSLista("CodOrcamento")) then
                                                                        cororcamento = RSLista.Fields("CodOrcamento")
                                                                        PerdasUsuario = RSLista.Fields("PerdasUsuario")
                                                                        codtipoorcamento = RSLista.Fields("codtipoorcamento")
                                                                    end if
                                                                %>
                                                    
                                                    						<option value="<% =RSLista.Fields("CodOrcamento") %>" title="<% =Replace(RSLista.Fields("Descricao"),"""","POLL")%>" i0="<% =Right(RSLista.Fields("Datai0"),2)+"/"+Left(RSLista.Fields("Datai0"),4) %>" <%if Clng(request("CodOrcamento")) = RSLista("CodOrcamento") then %> selected<% end if%>>
                                                    								<% =CStr(RSLista.Fields("CodOrcamento"))+" - "+Left(RSLista.Fields("Descricao"),70) %>
                                                    							</option>
                                                						
                                                					<% RSLista.MoveNext %>
                                                					<% Loop %>
                                            				</select>
                                    				
                                                    <br>
                                                            
                                                    <TEXTAREA COLS=85 ROWS=4 NAME="titulo" readonly="readonly"></TEXTAREA>
                                        
                                            </td>
                        		            </tr>
                        
                        
                                				<script>
                                					TitPlan(document.form.CodOrcamento.selectedIndex);
                                				</script>
                                				
                        				
                                    		<tr height="30px">
                                    		    <td colspan="2">
                                    		          <br>
                                    		          <%if Request("DepuraOK") = "True" then%>
                                    		                  <!----------------- 22/02/26 - Não é necessário para o S4
                                                              <div id="divPPerc" align="center">
                                                        			<a class="btn btn-primary" href="#" onclick="telaPerc();">
                                                    					   Planilha OK - Preencher percentuais
                                                              </a>
                                                   			  </div>
                                                              --------------------->
                                                    			
                                                    			<div id="divSegue" align="center">
                                                        			<a class="btn btn-success" href="JavaScript:envia('outro');" onclick="javascript:PosicionarDiv(true)">
                                                    					   Planilha OK - Cadastrar Contratação
                                                              </a>
                                                    			</div>
                                                    			</td></tr></table>
                                                    		
                                                  <%else%>
                                                    		
                                                    			<script>
                                                    				document.form.method = "get";
                                                    				document.form.action = "orc_cons.asp";
                                                    			</script>
                                                    		
                                                    			<input type="hidden" value="licit" name="origem">
                                                    			
                                                    		        <div id="divDepura" align="center">
                                                              			<a class="btn btn-warning" HREF="JavaScript:document.form.submit();" onclick="javascript:PosicionarDiv(true)">&nbsp;&nbsp;&nbsp;DEPURAÇÃO&nbsp;&nbsp;&nbsp;</a>
                                                              	</div>
                                                                
                                                                <script>
                                                                    var divDepura = document.getElementById("divDepura");
                                                                    divDepura.style.display = "block";
                                                                </script>	
                                                              	
                                                    			</td></tr></table>
                                                    			
                                                  <%end if%>
                                    		    </td>
                                    		</tr>
                                    		
                                <% else %>
                                
                                    <tr height="30px">
                        			          <td colspan="3">
                        			               <p>
                                                 <font face="Arial, Helvetica, sans-serif" size="2" color="#FF0000">
                                                      <b>Não existem planilhas para este tipo de contratação!</b>
                                                 </font> 
                        				             </p>
                        			          </td>
                                    </tr>
                        		
                        		    <%end if%>
                    		
                    		
                    		<%end if%>
                		
                		</table>
                          		
              </form>
              
              <!-------------
              <div class="alert alert-warning" role="alert">
                  Avise o responsável pelo cadastramento da RC e aguarde a numeração RC SiiS e SGL. Após o recebimento das numerações, preencha-os na opção "Editar Dados da Contratação".
              </div>
              -------------->
              
              


        </div>
        
    </div>

<br>

<p>&nbsp;</p>
<%
Conn.close
set Conn = nothing
%>
</body>
</html>


<script>
    //var conteudo = document.getElementById("div1");
    //conteudo.style.display = "none";
</script>

<div id="divUsuarios" onclick="javascript:PDivUsuarios(false);" style="background-color: #FFFFF1;width: 300;height: 200;overflow: auto;position: absolute;border-style:solid;border-width:thin;border-color:#FF0000">
       
</div>

<script>
  PDivUsuarios(false);
</script>




<div id="divHelp" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
    <table border="0" cellpadding="0" cellspacing="2" width="250" bgcolor="#FFFFF1">
      <tr bgcolor="#AA0000" height="21" style="font-size:12px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF">
        <td><b><i>Ajuda</i></b></td>
      </tr>
      <tr style="font-size:12px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#3E2700">
        <td>Tempo de duração do contrato. Será utilizado para a divisão da planilha, quando do envio das informações ao SiiS.</td>
      </tr>
      <tr style="font-size:12px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#3E2700">
        <td>Obs.: Fique atento ao "período" do contrato.</td>
      </tr>
      <tr style="font-size:12px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#3E2700">
        <td>Ex.: Se o tempo de contrato for inferior a 1 ano mas "pular" de um ano para outro, deve-se colocar 2 anos.</td>
      </tr>
    </table>                            
</div>

<script>
    var conteudo = document.getElementById("divHelp");
    conteudo.style.display = "none";
</script>