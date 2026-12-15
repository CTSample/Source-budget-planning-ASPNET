<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<script language="javascript" src="Ajax/funcoes.js?v=3"></script>

<html>
<head>
<title>Serviços Especiais</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

<script LANGUAGE="JavaScript">

//---------------------------------------------------------------------------------------------------
<!--#include file="include/EstaVazio.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/EInteiro.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/DuplicaCaracteres.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/substituir.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="Ajax/ajax.js"-->

//-------------------------------------------------------

function pdivBuscaSE(campo,visivel){  
  var conteudo = document.getElementById("divBuscaSE");
  
  if (visivel){
                                                  
    conteudo.style.display = "block";
    conteudo.style.left = 300;
    conteudo.style.top = 250;

  }
  else{
    conteudo.style.display = "none";
  }
}
    
//-------------------------------------------------------

function preencheComboSE(codorcamento,tipo,filtro,codGrupo)
{

       var comboNivel = createXMLHTTP();
                                                                                                                                                                                         
	   document.all.divBuscaSE.innerHTML = "<img src='img/loading.gif' border='0' width='90'>";
               
       comboNivel.open("post", "Ajax/buscaSE.asp?filtro="+ filtro +"&tipo="+ tipo +"&codorcamento=" + codorcamento + "&codGrupo=" + codGrupo, true);    

       comboNivel.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

       comboNivel.onreadystatechange=function(){
                  if (comboNivel.readyState==4){

                    	//Coloca o conteúdo da consulta na DIV da planilha
                    	document.all.divBuscaSE.innerHTML = comboNivel.responseText;
                        PDiv(true);	
                  }
      }

                        comboNivel.send(codorcamento);
}

//-------------------------------------------------------


jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
});


//---------------------------------------------------------------------------------------------------


function interceptKeys(e) {
    //Não usei pq se pressionar ctrl+v no onkeyup muito rápido não funciona, no onkeypress também não funcionou
    if (window.Event){ 
            codigo = e.which;
          }
          else{
            codigo = e.keyCode;
          }
          
      if ((e.ctrlKey) && (codigo == 86)){
          //alert("Ctrl + V");
          document.importform.submit();
      }    
}



//Não permite usar o "voltar" do browser
window.history.forward(1);

function Trim(str){return str.replace(/^\s+|\s+$/g,"");}

//---------------------------------------------------------------------------------------------------

function maxLengthTA(obj, limit, e) {
      if (window.Event){ 
            codigo = e.which;
          }
          else{
            codigo = e.keyCode;
          }
          
  		if ((obj.value.length >= limit) && (codigo != 13)) {
  			obj.value = obj.value.substring(0, limit-1);
  		}
  	}

//---------------------------------------------------------------------------------------------------

function IncluirAlterarServicoEspecial()
{     
  form = document.getElementById("incluiralterarservicoespecial");
if (form.Tipo.value=="I"){
   
  var cod_nosso = "";
	//var cod_areas = "32,33,34,35,36,37,38,39,40,41,42,49,50,51,52,53,54,55,60,61,63,64,65,66,67,68,69";
	var cod_areas = "32,33,34,35,36,37,38,39,40,41,42,44,46,50,51,52,53,54";
    
    if ((document.incluiralterarservicoespecial.ObrasSEng.value == "True") && (window.incluiralterarservicoespecial.upreco.value == 332)){
        alert('A unidade de medida verba não pode ser utilizada em planilhas de Obras e Serv. de Engenharia.');
        return false;
    }
    

	//if (!(cod_areas.indexOf(form.CodServicoEspecial.value.substring(0,2)) >= 0) && (!((form.codun.value == "1") && (cod_nosso.indexOf(form.CodServicoEspecial.value.substring(0,2)) >= 0)))){
  if (!(cod_areas.indexOf(form.CodServicoEspecial.value.substring(0,2)) >= 0)){
		alert("Esta faixa de código é de uso EXCLUSIVO da área de preços (EPC)! Verifique a tabela de grupos permitidos acima.");
		return false;
  }
}
	
	if (form.CodServicoEspecial.value.substring(4,6) == "00"){
		alert("Não são permitidos números de preços terminados em '00'!");
		return false;
	}
	
	if ( EstaVazio(form.CodServicoEspecial.value) )
	   	{alert("Preencha o campo \"Código\"");return false;}
	if ( ! EInteiro(form.CodServicoEspecial.value) )
	   	{alert("O campo \"Código\" deve ser um inteiro");return false;}
	if ( form.CodServicoEspecial.value.length < 6 )
	   	{alert("O campo \"Código\" deve ter 6 posições");return false;}
	//if ( form.CodServicoEspecial.value.substring(0,2) != 40 )
	//	{alert("O \"Código\" informado não pertence a um serviço especial");return false;}
		
	if ( EstaVazio(form.dpreco.value) )
	   	{alert("Preencha o campo \"Descrição\"");return false;}

	if ( form.upreco.selectedIndex == 0 )
		{alert("Preencha o campo \"Unidade de Medida\"");return false;}

	//PrecoUnitario = EDecimal2(form.PrecoUnitario.value,",.",2);
	//if (PrecoUnitario == "v")
	//	{PrecoUnitario = "0.00";}
	//if (PrecoUnitario == "e")
	//	{alert("Entrada inválida para o campo \"Preco Unitário\"");return false;}
	//if (PrecoUnitario == "s")
	//	{alert("Utilize apenas um separador para o campo \"Preço Unitário\"");return false;}

	//form.PrecoUnitario.value = PrecoUnitario;
	form.dpreco.value = DuplicaCaracteres(form.dpreco.value,"'");
	//form.Observacao.value = DuplicaCaracteres(form.Observacao.value,"'");
		
	//return true;
  
  document.incluiralterarservicoespecial.submit();
}

//---------------------------------------------------------------------------------------------------

function Limpar(form)
{
	return true;
}

//---------------------------------------------------------------------------------------------------

function CarregaDados(form)
{
	document.Acao.CodServicoEspecial.value = form.options[form.selectedIndex].value;
	document.Acao.submit();
}

//---------------------------------------------------------------------------------------------------

function ExcluirServicoEspecial(form)
{
	if (confirm ("Deseja realmente excluir esse serviço especial?"))
		return true;
	else
		return false;
}

//---------------------------------------------------------------------------------------------------

function ExcluirServicoEspecialNOVO()
{
	if (confirm ("Deseja realmente excluir esse serviço especial?"))
		return true;
	else
		return false;
}

//---------------------------------------------------------------------------------------------------

function ZerarServicosEspeciais(form)
{
	if (confirm ("Deseja realmente zerar todos os serviços especiais desta planilha?"))
		return true;
	else
		return false;
}

//---------------------------------------------------------------------------------------------------


function EDecimal2(numero,separadores,decimais)
{
//---------------------------------------------------------------------------------------------------
// Criado Por:  William Júnior Caetano
// Data......:  16/03/1999
// Atualizado:  16/03/1999
// Por.......:  William Júnior Caetano
// Descrição.:  ENTRADAS
//				numero = valor do campo do formulário
//				separadores = são os separadores a serem validados
//				decimais = quantidade maxima de casas decimais permitida
//				SAÍDAS
//				v - Se o campo estiver vazio
//				e - Se a entrada de dados for inválida
//				s - Se existir mais de um separador
//				ou o resultado do campo formatado com ponto (.) para separar as decimais			
//---------------------------------------------------------------------------------------------------

	var separador = new Array(99)
	
	if (numero == "")
		return "v";
	//esse retorno indica que o campo está vazio.
	
	for (var vaAux=0; vaAux<separadores.length; vaAux++)
	{
		separador[vaAux] = separadores.charAt(vaAux);
	}

	var existeseparador = 0;
	for (var vaAux=0; vaAux<numero.length; vaAux++)
	{
		var passou = true;
		for (var vaAux2=0; vaAux2<separadores.length; vaAux2++)
		{
			if ( numero.charAt(vaAux) == separador[vaAux2] )
				{existeseparador = existeseparador + 1; passou = false;}
		}
		if (existeseparador > 1)
			return "s";
		//esse retorno indica que existe mais de um separador no número
		if (passou)
		{
			if( ( (numero.charAt(vaAux) >= "0") && (numero.charAt(vaAux) <= "9") ) == false )  
				return "e";
			//esse retorno indica que a entrada de dados foi inválida.
		}
	}

	var resultado = "";		
	for (var vaAux=0; vaAux<separadores.length; vaAux++)
	{
		if ( numero.charAt(0) == separador[vaAux] )
		{
			resultado = "0.";
			for (var vaAux=1; vaAux<=decimais; vaAux++)
				{resultado = resultado + numero.charAt(vaAux);}
			return resultado;
		}
	}

	for (var vaAux=0; vaAux<numero.length; vaAux++)
	{
		for (var vaAux2=0; vaAux2<separadores.length; vaAux2++)
		{
			if ( numero.charAt(vaAux) == separador[vaAux2] )
			{
				resultado = resultado + ".";
				for (var vaAux3=1; vaAux3<=decimais; vaAux3++)
					{resultado = resultado + numero.charAt(vaAux+vaAux3);}
				return resultado;
			}
		}
		resultado = resultado + numero.charAt(vaAux);
	}
	
	resultado = resultado + ".";
	for (var vaAux=1; vaAux<=decimais; vaAux++)
		{resultado = resultado + "0";}
	return resultado;
}

//---------------------------------------------------------------------------------------------------

function formatanumero(e,campo){
	var codigo;
	//Seleciona opção correta para o browser, Netscape (which) ou IE (keyCode)
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}
	if (codigo < 48 || codigo > 57){
		return false;
	}
	//Variável recebe o valor do campo e concatena número digitado
	var valor = campo.value;
	valor += String.fromCharCode(codigo);

	//Apaga a vírgula e os pontos
	var s1="";
	for(i=0;i<valor.length;i++){
		if (!(isNaN(valor.charAt(i)))){
			s1 += valor.charAt(i);}
	}
	valor = s1;

	//Retira os zeros da esquerda
	for(i=0;(i<valor.length) && (valor.charAt(i) == 0);i++);
	valor = valor.substring(i,valor.length);

	//Se o tamanho da string for maior que 2, coloca ponto a cada três caracteres e vírgula 
	//para as casas decimais
	if (valor.length > 2){
		part1 = valor.substring(0,valor.length-2);
		part2 = valor.substring(valor.length-2,valor.length);

		for (i=part1.length-1,aux="",j=0;i >= 0;i--){
			aux += part1.charAt(i);
			j++;
			if ((j == 3) && (i > 0)){
				//aux += ".";
				j = 0;
			}
		}
		for (i=aux.length-1,valor="";i >= 0;i--){
			valor += aux.charAt(i);}

		valor += "," + part2;
	}

	// Se o tamanho da string for igual a 1, coloca "0,0" a esquerda
	if (valor.length == 1) valor = "0,0" + valor;

	// Se o tamanho da string for igual a 2, coloca "0," a esquerda
	if (valor.length == 2) valor = "0," + valor;


	//Retira o caracter digitado, pois já foi concatenado
	valor = valor.substring(0,valor.length-1);

	//Devolve o valor ao campo
	campo.value = valor;
}

//---------------------------------------------------------------------------------------------------

function sonum(e){
	var codigo;
	//Seleciona opção correta para o browser, Netscape (which) ou IE (keyCode)
	if (window.Event){ 
		codigo = e.which;
	}
	else{
	 	codigo = e.keyCode;
	}
	if (codigo < 48 || codigo > 57){
		return false;
	}
}

//---------------------------------------------------------------------------------------------------

//nbso
function incluir_servico(i0){
  docWindow=window.open('nbso_lista_comps.asp?i0='+i0,'00001', 'toolbar=no, width=550, height=400, directories=no, status=yes, scrollbars=yes, resizable=yes, menubar=no, top='+ eval((screen.height/2)-200) +', left=' + eval((screen.width/2)-275));
  docWindow.focus();
}

function incluir_servico2(){
    var servico = document.incluiralterarservicoespecial.dados_servico.value;
    document.incluiralterarservicoespecial.dados_servico.value = "";
    
    if (servico != ""){
      document.incluiralterarservicoespecial.CodServicoEspecial.value = servico.substring(0,servico.indexOf("#1"));
      document.incluiralterarservicoespecial.PrecoUnitario.value = servico.substring(servico.indexOf("#1")+2,servico.lastIndexOf("#2"));
      document.incluiralterarservicoespecial.Nome.value = servico.substring(servico.indexOf("#2")+2,servico.lastIndexOf("#3"));
      
      for (var i=0; i<document.incluiralterarservicoespecial.UnidadeMedida.options.length; i++){
        if (document.incluiralterarservicoespecial.UnidadeMedida.options[i].text == servico.substring(servico.indexOf("#3")+2,servico.lastIndexOf("#4"))){
          document.incluiralterarservicoespecial.UnidadeMedida.selectedIndex = i;
          break;
        }
      }
      
    }
}
//nbso


//---------------------------------------------------------------------------------------------------

function SubmitExcluir(CodOrcamento,CodServicoEspecial) {
    if (confirm ("Deseja realmente excluir os o serviço "+ CodServicoEspecial +"?"))
    {
      document.incluiralterarservicoespecial.Tipo.value = "E";
      document.incluiralterarservicoespecial.CodOrcamento.value = CodOrcamento; 
      //document.incluiralterarservicoespecial.CodServicoEspecial.value = CodServicoEspecial;
      document.incluiralterarservicoespecial.CodServicoEspecialExc.value = CodServicoEspecial;
      document.incluiralterarservicoespecial.action = "orc_servicoespecial_sql.asp";
      //document.incluiralterarservicoespecial.action = "orc_servicoespecial_sql.asp?CodServicoEspecial="+CodServicoEspecial+"&CodOrcamento="+CodOrcamento
      //alert(document.incluiralterarservicoespecial.CodServicoEspecial.value);
      document.incluiralterarservicoespecial.submit();   
    }
}

//--------------------------------------------------------------------------------------------------- 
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

	return curtop;
}


function formata(valor){
    var resultado=valor;
    if (String(valor).indexOf(",") > 0){
			if (((String(valor).substring(String(valor).indexOf(",")+1,String(valor).length)).length) == 1){
				resultado = valor + "0";
			}
		}
		else{
			resultado = valor + ",00";
		}
    
    return resultado;
}

function ConfirmaAtualiza(valor,coluna){
  var cod_areas = "32,33,34,35,36,37,38,39,40,41,42,44,46,50,51,52,53,54";
                       
  switch (coluna){
      case 1 :
                  
                  if ( valor.length < 6 )
	   	              {
                        alert("O campo \"Núm. Preço\" deve ter 6 dígitos!");
                        return false;
                    }
                  
                  if ( EstaVazio(valor) )
	   	              {
                        alert("Preencha o campo \"Núm. Preço\"");
                        return false;
                    }
                    
                  if ( ! EInteiro(valor) )
	   	             {
                      alert("O campo \"Núm. Preço\" deve ser um inteiro!");
                      return false;
                   }
                   
                    if (!(cod_areas.indexOf(valor.substring(0,2)) >= 0)){
                  		alert("Esta faixa de código é de uso EXCLUSIVO da área de preços (EPC)! Verifique a tabela de grupos permitidos acima.");
                  		return false;
                    }
           
                  //Verifica se o núm. de preço já está cadastrado
                  for (var lin=0; lin<document.getElementById("tabela").rows.length; lin++){          
                    
                		if (Trim(valor) == Trim(document.getElementById("tabela").rows[lin].cells[1].innerHTML)){
                			alert("Este número de preço já existe!");
                			return false;
                      break;
                		}
                	}
                  
                  //Verifica se o núm. de preço é exclusivo do departamento
                  var cod_areas = "32,33,34,35,36,37,38,39,40,41,42,44,46,49,50,51,52,53,54,55,60,61,62,63,64,65,66,67,68,69";
                  
                  if (!(cod_areas.indexOf(valor.substring(0,2)) >= 0)){
                		alert("Esta faixa de código é de uso EXCLUSIVO da área de preços (EPC)!");
                		return false;
                  }
                  
                  //Verifica se o núm de preço é terminado em "00"
                  if (valor.substring(4,6) == "00"){
                		alert("Não são permitidos números de preços terminados em '00'!");
                		return false;
                	}
                  
                  break;
               
                
      case 2 :    
                  if ( EstaVazio(valor) )
	   	              {
                        alert("O campo \"Descrição\" não pode estar vazio!");
                        return false;
                    }
                    
                   break; 
                    
      case 4 :  
                  if ( EDecimal2(valor,",.",2) == "e" )
	   	              {
                        alert("Valor inválido!");
                        return false;
                    }
                    
                   break;                
	
  }
  
  return true;
}

function ProximoCampo(e,linha,coluna,atual){
  var novoqual = "";
  var novacoluna = "";
   
  if (document.getElementById("orient").value == "vertical"){
  
                linha++;
                                
                setTimeout(function(){PosicionarDiv(atual,e,document.getElementById("tabela").rows[linha].cells[coluna],true,true)},1);
  }
  else {
  
                switch(coluna)
                {
                  case 1:
                    novoqual = "dpreco";
                    novacoluna = 2;
                    break;
                  case 2:
                    novoqual = "upreco";
                    novacoluna = 3;
                    break;
                  case 3:
                    novoqual = "valor";
                    novacoluna = 4;
                    break;
                  case 4:
                    novoqual = "obser";
                    novacoluna = 5;
                    break;
                  case 5:
                    novoqual = "npreco";
                    novacoluna = 1;
                    linha++;
                    break;
                }
                PosicionarDiv(novoqual,e,document.getElementById("tabela").rows[linha].cells[novacoluna],true,true);
                
  }
}

function pressEnter(e){
                        
          if (window.Event){ 
            codigo = e.which;
          }
          else{
            codigo = e.keyCode;
          }
          
          if (codigo == 13){
            return true;
          }
          else{
            return false;
          }
}                        

function PosicionarDiv(qual,e,campo,visivel,alterar){
        
  if (qual == "npreco"){  
      var conteudo = document.getElementById("divENPreco");
      var caixa = document.incluiralterarservicoespecial.ENpreco;
      var coluna = 1;
  }
  
  if (qual == "dpreco"){  
      var conteudo = document.getElementById("EDPreco");
      var caixa = document.incluiralterarservicoespecial.EDpreco;
      var coluna = 2;
  }
  
  if (qual == "upreco"){  
      var conteudo = document.getElementById("EUPreco");
      var caixa = document.incluiralterarservicoespecial.EUpreco;
      var coluna = 3;
  }
  
  if (qual == "valor"){  
      var conteudo = document.getElementById("EVPreco");
      var caixa = document.incluiralterarservicoespecial.valor;
      var coluna = 4;
      
  }
  
  if (qual == "obser"){  
      var conteudo = document.getElementById("EOPreco");
      var caixa = document.incluiralterarservicoespecial.EOpreco;
      var coluna = 5;
  }
  
  //caixa.focus();
  //alert(visivel +" - "+ alterar);
    
    
  var codigo;
  var i = 0;
  
  if (visivel){
        conteudo.style.display = "block";
        conteudo.style.left = findPosX(campo)+2;
        conteudo.style.top = findPosY(campo) - $('#scrollTab').scrollTop();
        
        //Seta a largura e altura dos campos selecionados
        caixa.style.width = campo.offsetWidth-3; 
        caixa.style.height = campo.offsetHeight;
         
        //Coloca o conteúdo no input para alteração        
        if (qual == "upreco"){
              for (i=0;i<=caixa.length-1;i++){
                  if (Trim(caixa.options[i].text) == Trim(campo.innerHTML)){
                     caixa.options[i].selected = true;
                     break; 
                  }
              }
              //caixa.value = campo.innerHTML;
              //caixa.campo_anterior = campo.parentNode.rowIndex;
              document.incluiralterarservicoespecial.campo_anterior.value = campo.parentNode.rowIndex;
              
              //caixa.valor_anterior = campo.innerHTML;
              document.incluiralterarservicoespecial.valor_anterior.value = campo.innerHTML;
              campo.innerHTML = "";
              
              caixa.focus();
        }
        else{
              if (Trim(campo.innerHTML) == "&nbsp;") {
                  caixa.value = "";
              }
              else{
                  caixa.value = Trim(campo.innerHTML);
              }
              
              //caixa.campo_anterior = campo.parentNode.rowIndex;
              document.incluiralterarservicoespecial.campo_anterior.value = campo.parentNode.rowIndex;
              
              document.incluiralterarservicoespecial.valor_anterior.value = campo.innerHTML;
              
              caixa.focus();
              
              if ((qual != "dpreco") && (qual != "obser")){
                caixa.select();
              }
              else{
                caixa.value=caixa.value;
              }
              
              
        }
  }
  else{
              
          if (window.Event){ 
            codigo = e.which;
          }
          else{
            codigo = e.keyCode;
          }
             
          if (alterar){
                //Se teclar enter ou selecionar uma unid., e o campo não estiver vazio
              	if ((codigo == 13 || qual == "upreco") && campo.value != ""){
                    var npreco = document.getElementById('tabela').rows[document.incluiralterarservicoespecial.campo_anterior.value].cells[1].textContent.trim().substring(1, 9);
                                
                    var valor = caixa.value;
                               
                    if (ConfirmaAtualiza(valor,coluna))
                      {   
                              
                         if (qual == "upreco"){
                              document.incluiralterarservicoespecial.valor_anterior.value = caixa.options[caixa.selectedIndex].text;
                          }
                          else{
                              document.incluiralterarservicoespecial.valor_anterior.value = caixa.value.toUpperCase();
                          } 
                                
                         //Grava o campo selecionado
                         updateSE(document.incluiralterarservicoespecial.CodOrcamento.value,npreco,valor,qual);
                            //alert("teste");
                         //Atualiza o campo
                         if (qual == "valor"){
                            document.getElementById('tabela').rows[document.incluiralterarservicoespecial.campo_anterior.value].cells[coluna].innerHTML = formata(document.incluiralterarservicoespecial.valor_anterior.value);
                            
                         }
                         else{
                             //document.getElementById('tabela').rows[caixa.campo_anterior].cells[coluna].innerHTML = caixa.valor_anterior;
                             document.getElementById('tabela').rows[document.incluiralterarservicoespecial.campo_anterior.value].cells[coluna].innerHTML = document.incluiralterarservicoespecial.valor_anterior.value;
                         }
                      }
                    
                    conteudo.style.display = "none";
                    
                    
                    ProximoCampo(e,document.incluiralterarservicoespecial.campo_anterior.value,coluna,qual);
                    
                    
                }
                else
                {
                    if (codigo == 27){
                      if (qual == "valor"){
                          document.getElementById('tabela').rows[document.incluiralterarservicoespecial.campo_anterior.value].cells[coluna].innerHTML = formata(document.incluiralterarservicoespecial.valor_anterior.value);
                      }
                      else{
                          document.getElementById('tabela').rows[document.incluiralterarservicoespecial.campo_anterior.value].cells[coluna].innerHTML = document.incluiralterarservicoespecial.valor_anterior.value;
                      }
                      conteudo.style.display = "none";
                    }
                }
                
          }
          else{
                  
              if (qual == "valor"){
                  document.getElementById("tabela").rows[document.incluiralterarservicoespecial.campo_anterior.value].cells[coluna].innerHTML = formata(document.incluiralterarservicoespecial.valor_anterior.value);
              }
              else{
                  document.getElementById("tabela").rows[document.incluiralterarservicoespecial.campo_anterior.value].cells[coluna].innerHTML = document.incluiralterarservicoespecial.valor_anterior.value;
              }
              
              conteudo.style.display = "none";
          }
  }
  
}

//---------------------------------------------------------------------------------------------------

function AbrirServEsp(codorc,obj,i0){
  JanelaSE = window.open("se_importsrv_be.asp?Apelido="+ obj.value +"&i0="+ i0 +"&codorcamento="+ codorc +",BancoSE,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no,copyhistory=no,width=950,height=400");
  //xxx = "se_importsrv_be.asp?Apelido="+ obj.value +"&i0="+ i0 +"&codorcamento="+ codorc +",'BancoSE','toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no,copyhistory=no,width=950,height=400')";
  //onChange="javascript:window.open('se_importsrv_be.asp?Apelido='+ this.value +'&i0=<%=Datai0%>&codorcamento=<%=request("CodOrcamento")%>','BancoSE','toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no,copyhistory=no,width=950,height=400')"
}

//---------------------------------------------------------------------------------------------------


function DivHelp(visivel,campo){
    var conteudo = document.getElementById("divHelp");
    
    if (visivel){
        conteudo.style.display = "block";
        conteudo.style.left = findPosX(campo)-740;
        conteudo.style.top = findPosY(campo)+17;
    }
    else{
        conteudo.style.display = "none";
    }
}

jQuery(document).ready(function () {

    jQuery('[data-toggle="tooltip"]').tooltip();
    
    //**********************************************
    
    $("[data-toggle=popover]").popover();
    
    
    $('.alert').alert();
    
    //**********************************************
    
    $.ajaxSetup({ cache: false });
    
    //**********************************************
    
    pop2 = "O Núm. Preço deve ser iniciado conforme a tabela abaixo:<br><img src='img/ranges.jpg'>";
    
    $(".popRange").mouseenter(function() {
        var e = $(this);
        
        $(e).popover({
            html: true,
                    content: function() {
                      return pop2;
                    }
        });
         
         $(e).popover("show");
    });
    
    $(".popRange").mouseleave(function() {
        $(this).popover("hide");
    });
            
});

</script>

<style>
.popover{
    max-width: 100%; /* Max Width of the popover (depending on the container!) */
}
</style>

</head>


<%if session("codgrupousuario") > 30 then%>
      <!--nbso-->
      <body onfocus="incluir_servico2()">
      <!--nbso-->
<%else%>
      <body>
<%end if%>

<% 'Carga de variáveis que serão utilizadas no programa %>
<% Controle				= Request("Controle") %>

<% CodOrcamento			= Request("CodOrcamento") %>
<% CodFrente			= Request("CodFrente") %>
<% CodServicoEspecial	= Request("CodServicoEspecial") %>

<% 'Esse request existe para receber o codigo e efetuar uma inclusao apos a mensagem %>
<% 'de servico nao cadastrado. %>
<% CodServico			= Request("CodServico") %>




    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 95%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Serviços Especiais
        </div>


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
                    SQL = "EXECUTE pesOrcamento " & CodOrcamento
                	  Set RS = CONN.Execute(SQL)
                		Descricao = RS("Descricao")
                        Datai0 = RS("Datai0")
                        ObrasSEng = RS("ObrasSEng")
                		RS.Close 
                  %>
                
                  <table width="95%" border="0" cellpadding="5" cellspacing="0" align="center" bordercolor="#000099">
                      <tr>
                          <td width="50%" valign="top" align="left">
                          
                                  <table width="100%" height="150px" border="1" cellpadding="4" cellspacing="0">
                              				<tr height="30px" style="background-color:#396da0; font-size:16px; color: #fff;">
                                					<td colspan="2" >
                                    					<b><i>&nbsp;Planilha:</i></b>
                                          </td>
                                      </tr>
                                      <tr style="font-size:12px;">
                                          <td width="15%"><b>OBJETO: </b></td>
                                          <td width="85%"><% =Descricao %></td>
                                      </tr>
                                      <tr style="font-size:12px;">
                                          <td><b>I0: </b></td>
                                          <td><% =right(Datai0,2) &"/"& left(Datai0,4) %></td>
                                      </tr>
                                      <tr style="font-size:12px;">
                                          <td><b>Id: </b></td>
                                          <td><% =Codorcamento %></td>
                                      </tr>
                                      <tr>
                                        <td colspan="2">
                                            <a href="<%=Session("VoltarPlan")%>" class="btn btn-primary btn-sm"><< voltar</a>
                                        </td>
                                      </tr>
                        				</table>
                          
                          </td>
                          
                          <td width="50%" align="right" valign="top">
                                <table width="100%" height="150px" border="1" cellpadding="4" cellspacing="0">
                      				<tr height="30px" style="background-color:#396da0; font-size:16px; color: #fff;">
                      					<td>
                   						      <b><i>&nbsp;Importação de serviços</i></b>
                      					</td>
                      				</tr>
                                    
                                    <tr>
                      					<td>
                   						       <a href="javascript:pdivBuscaSE(this,true);preencheComboSE(<%=Codorcamento%>,'listaG','','');" class="btn btn-primary btn-sm">Procurar serviços especiais</a>      
                      					</td>
                      				</tr>
                                      
                                      
                        		</table>
                          </td>
                      <tr>
                  </table>
                
                
                
                
                <form action="orc_servicoespecial_sql.asp" id="incluiralterarservicoespecial" name="incluiralterarservicoespecial" onSubmit="return IncluirAlterarServicoEspecial(this);">
                
                    
                        <!------------------------------------onSubmit="return IncluirAlterarServicoEspecial(this);"---------------------------------------------------------->
                        
                        
                        <!---------------------
                        <input type="hidden" name="Tipo" value="E">
                        <input type="hidden" name="CodServicoEspecial">
                        --------------->
                        
                        <input type="hidden" name="CodOrcamento" value="<%=Codorcamento%>">
                        <input type="hidden" name="CodServicoEspecialExc" value="">
                        <input type="Hidden" name="Tipo" value="A">
                        
                        <input type="Hidden" name="ObrasSEng" value="<%=ObrasSEng%>">
                        
                        <input type="Hidden" name="valor_anterior" value="">
                        <input type="Hidden" name="campo_anterior" value="">
                        
                        <%                        
                        SQL = "select codunidademedida, nome, UPPER(descricao) as descricao from unidademedida where exibir=1 order by nome"
                        Set RS_Unid = CONN.Execute(SQL)
                        
                        'SQL = "select se.CodServicoEspecial, se.nome, un.nome as unid, se.precounitario, isnull(se.observacao,'&nbsp;') as observacao from servicoespecial se, unidademedida un where se.CodUnidadeMedida=un.CodUnidadeMedida and se.codorcamento=" & CodOrcamento & " order by se.codservicoespecial"
                        
                        SQL = "select s.codservico as CodServicoEspecial, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codserv, s.DescrCompleta as nome, un.nome as unid, p.precounitario, '&nbsp;' as observacao"
                        SQL = SQL & " from banco.dbo.Servicos s"
                        SQL = SQL & " inner join precoServicoEspecial p ON s.CodServico=p.codservico"
                        SQL = SQL & " inner join banco.dbo.unidademedida un  ON s.CodUnidadeMedida=un.CodUnidadeMedida"
                        SQL = SQL & " where s.Status=2 and s.Tipo_BE='2' and p.codorcamento=" & CodOrcamento 
                        SQL = SQL & " order by s.DescrCompleta"
                        Set RS = CONN.Execute(SQL)
                        %>
                        
                                                
                        <div style="width: 98.8%;" align="center">
                              <table width="95%" align="center" border="1" cellpadding="0" cellspacing="0" style="border: #9999FF 1px solid">  
                              
                                    <tr style="background-color:#396da0; font-size:16px; color: #fff;">
                                          <td width="10%" align="center" colspan="2" style="border: #fff 1px solid; font-weight: bolder;">
                                                Núm. Preço
                                          </td>
                                          <td width="27%" style="border: #fff 1px solid; font-weight: bolder;">
                                                &nbsp;Descrição
                                          </td>
                                          <td width="10%" align="center" style="border: #fff 1px solid; font-weight: bolder;">
                                                Unid. Medida
                                          </td>
                                          <td width="10%" align="center" style="border: #fff 1px solid; font-weight: bolder;">
                                                Valor
                                          </td>
                                          <td width="43%" align="center" rowspan="2" style="border: #fff 1px solid; font-weight: bolder;">
                                                Observação
                                          </td>
                                    </tr>
                                    
                                    
                                    
                                    <!----------------------------------------
                                    <tr style="background-color:#396da0; font-size:16px; color: #fff;">
                                          <td align="center" colspan="2" style="border: #fff 1px solid; font-weight: bolder;">
                                                <input type="text" id="CodServicoEspecial" name="CodServicoEspecial" value="" maxlength="6" size="8">
                                          </td>
                                          <td align="center" style="border: #fff 1px solid; font-weight: bolder;">
                                                <input type="text" name="dpreco" value="" maxlength="40" size="43">
                                          </td style="border: #fff 1px solid; font-weight: bolder;">
                                          <td align="center">
                                                <select name="upreco" style="width:100px;" onchange="javascript:if (this.value == 332) {alert('Atenção: As licitantes não podem alterar os valores de serviços com a unidade VERBA!');}">
                                                    <option value="0">Unid. Med.</option>
                                                    <%While Not RS_Unid.eof%>
                                                        <option value="<%=RS_Unid("codunidademedida")%>"><%=RS_Unid("Nome")%> - <%=RS_Unid("Descricao")%></option>
                                                    <%  
                                                  	RS_Unid.MoveNext
                                                  	Wend
                                                  	%>
                                                </select>
                                          </td>
                                          <td align="center" style="border: #fff 1px solid; font-weight: bolder;">
                                                <button type="button" class="btn btn-success" onclick="javascript:document.incluiralterarservicoespecial.Tipo.value = 'I';IncluirAlterarServicoEspecial();">Incluir</button>
                                          </td>
                                    </tr>
                                    --------------------------------------->
                                    
                                </table>
                          </div>
                          
                          
                                
                          <div class="overflow-scroll" id="scrollTab" style="width: 100%;height: 53%;" align="center">
                          
                                <table id="tabela" width="95%" align="center" border="1" cellpadding="3" cellspacing="0" style="border: #9999FF 1px solid;font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:11px;">
                                      <%While Not RS.eof%>
                                          <tr bgcolor="#FFFFFF">
                                              <td width="3%" align="center" style="border: #000 1px solid;">
                                                  <img src="img/x.gif" alt="Excluir o serviço" onclick="javascript:SubmitExcluir(<% =CodOrcamento %>,<%=RS("CodServicoEspecial")%>)" onmousemove="javascript:this.style.cursor='pointer'">
                                              </td>
                                              <td width="7%" align="center" style="border: #000 1px solid;" onclick="">
                                                  <input type="hidden" name="CodServicoEspecial" value="<%=RS("CodServicoEspecial")%>">  
                                                  <%=RS("codserv")%>
                                              </td>
                                              <td width="27%" style="border: #000 1px solid;" onclick="">
                                                  <%=RS("nome")%>
                                              </td>
                                              <td width="10%" align="center" style="border: #000 1px solid;" onclick="">
                                                  <%=RS("unid")%>
                                              </td>
                                              <td width="10%" align="right" style="border: #000 1px solid;" onKeyPress="return SoNum(event)" onclick="javascript:PosicionarDiv('valor',event,this,true)" <%'if isnull(RS("sempreco")) then%>tp="n"<%'else%>tp="s"<%'end if%>>
                                                  <%=FormatNumber(RS("precounitario"))%>
                                              </td>
                                              <!-----------
                                              <td width="43%" align="left" style="border: #000 1px solid;" onclick="javascript:PosicionarDiv('obser',event,this,true)">
                                              ------------->
                                              <td width="43%" align="left" style="border: #000 1px solid;" onclick="">
                                                  <%=RS("observacao")%>
                                              </td>
                                          </tr>
                                      <%  
                                    	RS.MoveNext
                                      Wend
                                    	%>
                                
                                </table>
                                
                          </div>
                        
                        
                        <!---------------------------------------------------------------------------------------------->
                        
                        <div id="divENPreco" style="position: absolute;">
                          <input type="text" size="8" maxlength="6" style="background-color:#FAFBDC;text-align:center" name="ENpreco" value="" onkeyup="javascript:if (pressEnter(event)) {PosicionarDiv('npreco',event,this,false,true);}" onBlur="javascript:PosicionarDiv('npreco',event,this,false,false)">
                        </div>
                        
                        <div id="EDPreco" style="position: absolute;">
                          <!-- <input type="text" size="81" style="background-color:#FAFBDC" name="EDpreco" value="" style="text-align:left" onkeyup="javascript:if (pressEnter(event)) {PosicionarDiv('dpreco',event,this,false,true);}" onBlur="javascript:PosicionarDiv('dpreco',event,this,false,false)">  -->
                          
                          <textarea name="EDpreco" wrap="PHYSICAL" maxlength="40" onKeyPress="javascript:maxLengthTA(this,40,event)" style="background-color:#FAFBDC" onkeyup="javascript:if (pressEnter(event)) {PosicionarDiv('dpreco',event,this,false,true);}" onBlur="javascript:PosicionarDiv('dpreco',event,this,false,false)"></textarea>
                          
                        </div>
                        
                        <div id="EUPreco" style="position: absolute;">
                        
                          <select name="EUpreco" style="background-color:#FAFBDC;width=105px" onchange="javascript:if (this.value == 332) {alert('Atenção: As licitantes não podem alterar os valores de serviços com a unidade VERBA!');};PosicionarDiv('upreco',event,this,false,true);" onBlur="javascript:PosicionarDiv('upreco',event,this,false,false)">
                              <%RS_Unid.MoveFirst%>
                              <%While Not RS_Unid.eof%>
                                 <option value="<%=RS_Unid("codunidademedida")%>"><%=RS_Unid("Nome")%></option>
                              <%  
                              RS_Unid.MoveNext
                              Wend
                              %>
                          </select>
                          
                        </div>
                        
                        <div id="EVPreco" style="position: absolute;">
                          <input type="text" size="14" style="background-color:#FAFBDC" name="valor" value="" style="text-align:right" onkeyup="javascript:if (pressEnter(event)) {PosicionarDiv('valor',event,this,false,true);}" onBlur="javascript:PosicionarDiv('valor',event,this,false,false)">
                        </div>
                        
                        <div id="EOPreco" style="position: absolute;">
                          <!---  <input type="text" size="41" style="background-color:#FAFBDC" name="EOpreco" value="" style="text-align:left" onkeyup="javascript:if (pressEnter(event)) {PosicionarDiv('obser',event,this,false,true);}" onBlur="javascript:PosicionarDiv('obser',event,this,false,false)">   -->
                          
                          <textarea name="EOpreco" wrap="PHYSICAL" onKeyPress="javascript:maxLengthTA(this,255,event)" style="background-color:#FAFBDC" onkeyup="javascript:if (pressEnter(event)) {PosicionarDiv('obser',event,this,false,true);}" onBlur="javascript:PosicionarDiv('obser',event,this,false,false)"></textarea>
                          
                        </div>
                        
                        <script>
                          var conteudo = document.getElementById("EVPreco");
                          var divENPreco = document.getElementById("divENPreco");
                          var divEDPreco = document.getElementById("EDPreco");
                          var divEUPreco = document.getElementById("EUPreco");
                          var divEOPreco = document.getElementById("EOPreco");
                          
                          conteudo.style.display = "none";
                          divENPreco.style.display = "none";
                          divEDPreco.style.display = "none";
                          divEUPreco.style.display = "none";
                          divEOPreco.style.display = "none";
                        </script> 
                
                
                </form>
                
                
                <% If Controle <> "" Then %>
                	<% If Controle = "I" Then %>     
                	   <%
                        'script = "<script>alert(""Serviço especial "& CodServicoEspecial &" incluído com sucesso!!!"");</script>"
                        'response.write(script)
                     %>
                		<%' Controle = "Serviço especial incluído com sucesso!!!" %>
                	<% End If %>
                	
                	
                	<% If Controle = "X" Then %>
                	   <% script = "<script>alert(""ERRO! O serviço especial "& CodServicoEspecial &" já está cadastrado!!!"");</script>"
                        response.write(script)
                     %>
                		<%'' Controle = "O serviço especial informado já está cadastrado!!!" %>
                	<% End If %>
                	
                	
                	<% If Controle = "A" Then %>
                		<%'' Controle = "Serviço especial alterado com sucesso!!!"%>
                	<% End If %>
                	
                	
                	<% If Controle = "E" Then %>
                	   <% 'script = "<script>alert(""Serviço especial "& CodServicoEspecial &" excluído com sucesso!!!"");</script>"
                        'response.write(script)
                     %>
                		<%'' Controle = "Serviço especial excluído com sucesso!!!" %>
                	<% End If %>
                	
                	
                	<% If Controle = "U" Then %>
                	   <% script = "<script>alert(""ERRO! O serviço "& CodServicoEspecial &" está sendo utilizado na planilha!!!"");</script>"
                        response.write(script)
                     %>
                		<%'' Controle = "Esse serviço especial já foi utilizado!!!" %>
                	<% End If %>
                	
                	
                	<% If Controle = "N" Then %>
                	   <% script = "<script>alert(""ERRO! O código de serviço "& CodServicoEspecial &" já está cadastrado como normal!!!"");</script>"
                        response.write(script)
                     %>
                		<%'' Controle = "O código de serviço informado já está cadastrado como normal" %>
                	<% End If %>
                  
                  <!------------------
                	<tr>
                		<td>
                			<table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
                			<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
                				<td bordercolor="#330099" align="center">
                					<b><%'=Controle %></b>
                				</td>
                			</tr>
                			</table>
                		</td>
                	</tr>
                	---------->
                <% End If %>
                
                
                	</td> 
                </tr> 
                </table>
                
                <% CONN.Close %>
                
                
                
                
                
    </div>



    <div id="divBuscaSE" style="background-color: #FFFFFF;width: 800px;height: 345px;position: absolute;border-style:solid;border-width:4px;border-color:#000;-webkit-border-radius:10px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: left;">
                              
    </div>
    
    <script>
    pdivBuscaSE(null,false);
    </script>

</body>
</html>



<div id="divHelp" style="position: absolute">
    <img src="img/Help_SE.jpg">                 
</div>

<script>
    var conteudo = document.getElementById("divHelp");
    conteudo.style.display = "none";
</script>