function IncluirEspecial(cs,cf,co,cun,linha,nivel,descr,tipo,GM){
    InsereServ(cs,cf,co,cun,linha,nivel,descr,tipo,null,GM);
}

//Fun��o para sele��o m�ltipla - Julio - 09/10/2012
function sG(obj){
  var range = "";
  var i = 0;
  var fim=0;
  var checar=false;
  
  //alert(obj.name+" - "+obj.id);
  //alert(obj.name);
  
  //Desmarca todos: frentes, grupos e subgrupos relacionados
  if (document.getElementById(obj.id).checked == true){
      for(i=0;i<document.getElementById('PLAN_TABELA').rows.length;i++){
      
          if (
                ((Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) == obj.id.substring(2,4)+"000000") ||
                (Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) == obj.id.substring(2,6)+"0000") ||
                (Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) == obj.id.substring(2,8)+"00")) &&
                (Trim(document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText) != obj.id.substring(2,10))
              ){
              document.getElementById(Trim("cb"+document.getElementById('PLAN_TABELA').rows[i].cells[1].innerText)).checked = false;
          }
          
      }
  }
                        
  //Define o alcance da marca��o
  if (obj.id.substring(4,10) == "000000"){
                fim = 2;
                range = obj.id.substring(2,4);
                checar=true;
  }
  else if (obj.id.substring(6,10) == "0000"){
                fim = 4;
                range = obj.id.substring(2,6);
                checar=true;
  }
  else if (obj.id.substring(8,10) == "00"){
                fim = 6;
                range = obj.id.substring(2,8);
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


function deleteRow(r,tipo)
{
var i=r.parentNode.rowIndex;
var achou = false;

document.getElementById('PLAN_TABELA').deleteRow(i);

if (tipo != "S"){

	while (achou == false){
		var tam = document.getElementById('PLAN_TABELA').rows[i].cells[1].innerHTML.length;
		if (tipo == "G"){
			var difer = 2;
		}
		else{
			var difer = 0;
		}

		if (tam == 8){
			var final = document.getElementById('PLAN_TABELA').rows[i].cells[1].innerHTML.substring(6-difer,8);
		}
		else{
			var final = document.getElementById('PLAN_TABELA').rows[i].cells[1].innerHTML.substring(tam-7-difer,tam-5);
		}

		if (((tipo == "G") && (final == "0000")) || ((tipo == "SG") && (final == "00"))){
			achou = true;
			break;
		}		

		document.getElementById('PLAN_TABELA').deleteRow(i);

	}
}
}

//-------------------------------------------------------

function DeleteServ(cs,cf,co,obj){
	var aaa = createXMLHTTP();
	var d = new Date();

        aaa.open("get", "Ajax/plan_servico_sqlX.asp?codservico="+ cs +"&codfrente="+ cf +"&codorcamento="+ co +"&Tipo=E&dt="+d.getTime(), true); 

        aaa.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

        aaa.onreadystatechange=function(){
                          if (aaa.readyState==4){

			deleteRow(obj,"S");
			

	//Coloca o conte�do da consulta na DIV da planilha
              // document.all.divComboNivel.innerHTML = comboNivel.responseText;
		}}

                 aaa.send(cs);                
}

//-------------------------------------------------------

function DeleteGrupo(cf,csf,co,obj){
	var aaa = createXMLHTTP();
	var d = new Date();
	var lc = cf.parseFloat + 1000000;

        aaa.open("get", "Ajax/plan_grupo_sqlX.asp?CodOrcamento="+co+"&CodFrente="+cf+"&CodSubFrente="+csf+"&LimiteCodFrente="+lc+"&Tipo=E&dt="+d.getTime(), true); 

        aaa.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

        aaa.onreadystatechange=function(){
                          if (aaa.readyState==4){

			deleteRow(obj,"G");
			

	//Coloca o conte�do da consulta na DIV da planilha
              // document.all.divComboNivel.innerHTML = comboNivel.responseText;
		}}

                 aaa.send(null);                
}

//-------------------------------------------------------

function DeleteSubGrupo(cf,csf,co,obj){
	var aaa = createXMLHTTP();
	var d = new Date();

        aaa.open("get", "Ajax/plan_subgrupo_sqlX.asp?CodOrcamento="+co+"&CodSubFrente="+cf+"&CodSSubFrente="+csf+"&Tipo=E&dt="+d.getTime(), true); 

        aaa.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

        aaa.onreadystatechange=function(){
                          if (aaa.readyState==4){

			deleteRow(obj,"SG");
			

	//Coloca o conte�do da consulta na DIV da planilha
              // document.all.divComboNivel.innerHTML = comboNivel.responseText;
		}}

                 aaa.send(null);                
}

//-------------------------------------------------------

function SelecQuant2(){
	var campo = this;
	//alert(x);
      	campo.focus();
	campo.select();
}

//-------------------------------------------------------

function SelecLinha2(){
  var campo = this; 
	if ((campo.tipo != "F") &&(campo.tipo != "G") && (campo.tipo != "SG"))
	{
	campo.style.background = "#DCDCDC";
	}
}

//-------------------------------------------------------

function UnSelecLinha2(){
  var campo = this;
	if ((campo.tipo != "F") &&(campo.tipo != "G") && (campo.tipo != "SG"))
	{
		campo.style.background = "#FFFFFF";
	}
}

//-------------------------------------------------------

function verifLinha(linha,nivel)
    {
	codlinha = document.getElementById('PLAN_TABELA').rows[linha-1].cells[1].getAttribute('codlinha');

      if (nivel=="G")
        {
	  if (codlinha .substring(0,2) == "<A"){                           
	          var FrenteAtual = codlinha.substring(codlinha.length-13,codlinha.length-11);
	  }
	  else{
	  	  var FrenteAtual = codlinha.substring(0,2);
	  }
 
                
          for (i=linha;i<=document.getElementById("PLAN_TABELA").rows.length-1;i++)
          {
		
	   codlinha2 = document.getElementById('PLAN_TABELA').rows[i].cells[1].getAttribute('codlinha');
	
           if (codlinha2.substring(0,2) == "<A")
            {
              var inicItemiz = codlinha2.length-13; 
              var fimItemiz = codlinha2.length-11;
            }
            else
            {
              var inicItemiz = 0;
              var fimItemiz = 2;
            }
          
          	
            if (codlinha2.substring(inicItemiz,fimItemiz) != FrenteAtual) {
              return i;
              break;
            }
          }
        }
      
      if (nivel=="SG")
        { 
	  if (codlinha.substring(0,2) == "<A"){                           
          	var GrupoAtual = codlinha.substring(codlinha.length-13,codlinha.length-9);
	  }
	  else{
		var GrupoAtual = codlinha.substring(0,4);
	  }
       
          for (i=linha;i<=document.getElementById("PLAN_TABELA").rows.length-1;i++)
          {
	    codlinha2 = document.getElementById('PLAN_TABELA').rows[i].cells[1].getAttribute('codlinha');
	
            if (codlinha2.substring(0,2) == "<A")
            {
              var inicItemiz = codlinha2.length-13; 
              var fimItemiz = codlinha2.length-9;
            }
            else
            {
              var inicItemiz = 0;
              var fimItemiz = 4;
            }
            
            if (codlinha2.substring(inicItemiz,fimItemiz) != GrupoAtual) {
              return i;
              break;
            }
          }
        }
        
      if (nivel=="S") 
        { 
	  if (codlinha .substring(0,2) == "<A"){                           
	          var SubGrupoAtual = codlinha.substring(codlinha.length-13,codlinha.length-7);
	  }
	  else{
	  	  var SubGrupoAtual = codlinha .substring(0,6);
	  }
		
		
          for (i=linha;i<=document.getElementById("PLAN_TABELA").rows.length-1;i++)
          {
	    codlinha2 = document.getElementById('PLAN_TABELA').rows[i].cells[1].getAttribute('codlinha');	
		
            if (codlinha2.substring(0,2) == "<A")
            {
              var inicItemiz = codlinha2.length-13; 
              var fimItemiz = codlinha2.length-7;
            }
            else
            {
              var inicItemiz = 0;
              var fimItemiz = 6;
            }
            		
            if (codlinha2.substring(inicItemiz,fimItemiz) != SubGrupoAtual) {
              return i;
              break;
            }
          }
        }

	return document.getElementById("PLAN_TABELA").rows.length;
      
    }



function createXMLHTTP() 
            {
                        var ajax;
                        try 
                        {
                                   ajax = new ActiveXObject("Microsoft.XMLHTTP");
                        } 
                        catch(e) 
                        {
                                   try 
                                   {
                                               ajax = new ActiveXObject("Msxml2.XMLHTTP");
                                               alert(ajax);
                                   }
                                   catch(ex) 
                                   {
                                               try 
                                               {
                                                           ajax = new XMLHttpRequest();
                                               }
                                               catch(exc) 
                                               {
                                                            alert("Esse browser n�o tem recursos para uso do Ajax");
                                                            ajax = null;
                                               }
                                   }
                                   return ajax;
                        }
            
            
                           var arrSignatures = ["MSXML2.XMLHTTP.5.0", "MSXML2.XMLHTTP.4.0",
                                                                                      "MSXML2.XMLHTTP.3.0", "MSXML2.XMLHTTP",
                                                                                      "Microsoft.XMLHTTP"];
                           for (var i=0; i < arrSignatures.length; i++) 
                           {
                                               try 
                                               {
                                                           var oRequest = new ActiveXObject(arrSignatures[i]);
                                                           return oRequest;
                                               } 
                                               catch (oError) 
                                               {
                                       }
                           }
                        
                                      throw new Error("MSXML is not installed on your system.");
            }

function RetornaServ(codservico,codfrente,codorcamento,codun,linha,nivel,tipo,GM,LC116,NBS){
	
    var pLinha = verifLinha(linha,nivel);
    var oForm = document.forms["fplan"];
    //var codservico = parseInt(codserv.substring(1,9),10);

    var x=document.getElementById("PLAN_TABELA").insertRow(pLinha);

    var w=x.insertCell(0);
    var y=x.insertCell(1);
    var z=x.insertCell(2);
    var m=x.insertCell(3);
    var n=x.insertCell(4);
    var o=x.insertCell(5);
    var p=x.insertCell(6);
    var q=x.insertCell(7);
    var r=x.insertCell(8);
    var s=x.insertCell(9);
    //var t=x.insertCell(10);

    //Monta um vetor das c�lulas
    var cells = new Array();
    cells[0] = w;
    cells[1] = y;
    cells[2] = z;
    cells[3] = m;
    cells[4] = n;
    cells[5] = o;
    cells[6] = p;
    cells[7] = q;
    cells[8] = r;
    cells[9] = s;
    //cells[10] = t;
									
     //Barra de progresso
     z.innerHTML = "<img src='img/ajax-loader.gif' border='0'>";
	
    //Seta configura��es da linha inserida---------------------------------
    //----------------------------------
    //-----------------------------------

    x.style.height = "25px";
    x.style.fontSize = "11px";
    x.style.fontFamily = "Verdana, Arial, Helvetica, sans-serif";
    
    if (nivel == "G"){
      x.style.backgroundColor = "#00EFFA"; 
    } else if (nivel == "SG"){
      x.style.backgroundColor = "#CAEFFA";
    } else {
      x.style.backgroundColor = "#FFFFFF";
    }
    //--------------------------------------------------------------------


     //Seta configura��es das c�lulas da linha inserida---------------------
    //for (i=0;i<=10;i++)
    for (i=0;i<=9;i++)
    {
      if (i<8){
        cells[i].style.borderRightStyle = "solid";
        cells[i].style.borderRightWidth = "1px";
      }
      cells[i].style.borderBottomStyle = "solid";
      cells[i].style.borderBottomWidth = "1px";
      
    }
    //----------------------------------------------------------------------
		

	var comboServ = createXMLHTTP();
		//alert("Ajax/RetornaServ.asp?codorcamento="+codorcamento+"&codfrente="+codfrente+"&codservico="+codservico+"&codun="+codun+"&tipo="+tipo+"&nivel="+nivel);
	               //window.open("Ajax/RetornaServ.asp?codorcamento="+codorcamento+"&codfrente="+codfrente+"&codservico="+codservico+"&codun="+codun+"&tipo="+tipo+"&nivel="+nivel);
	//alert(tipo);
	comboServ.open("post", "Ajax/RetornaServ.asp?codorcamento="+codorcamento+"&codfrente="+codfrente+"&codservico="+codservico+"&codun="+codun+"&tipo="+tipo+"&nivel="+nivel, true);

	comboServ.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

	comboServ.onreadystatechange=function(){
                          if (comboServ.readyState==4){

		//Coloca o conte�do da consulta na DIV da planilha
               		document.all.divServ.innerHTML = comboServ.responseText;  


	
		var item = document.getElementById('ServRetorno').rows[0].cells[1].innerHTML;
 
		//-------ITEM COM 12 CASAS - 15/02/17	
		//if (item.length == 10) {item = "00" + item};
		//if (item.length == 11) {item = "0" + item};

		if (item.length == 7) {item = "0" + item};

		//if (codservico .length == 6) {
			codservicocb = codservico + "   ";
		//}else{
		//	codservicocb = codservico;
		//}
			
		w.innerHTML = "<input type=\"checkbox\" style=\"zoom: 1.3;\" name=\""+ "cb" + item + "_" + codservicocb +"\">";
		w.style.textAlign = "center";
		
		var grupoatual = codservico.substring(0,2);
		var subgrupoatual = codservico.substring(0,4);
		
		y.innerHTML=item;

		y.setAttribute("codlinha",item);
			
		y.style.textAlign = "center";
		z.innerHTML=document.getElementById('ServRetorno').rows[0].cells[2].innerHTML;

		//if (codservico == ""){ SiiS - Grupo e Sub n�o tem c�digo, s� servi�os
		if (nivel != "S") {
			m.innerHTML="&nbsp;";
		}
		else{
			m.innerHTML=document.getElementById('ServRetorno').rows[0].cells[3].innerHTML;
		}

		m.style.textAlign = "center";
		n.innerHTML=document.getElementById('ServRetorno').rows[0].cells[4].innerHTML;
		n.style.textAlign = "center";

    		//Seta configura��es da linha inserida---------------------------------
    		if (nivel=="S")
      		{
        		//x.onmouseover = SelecLinha2;
        		//x.onmouseout = UnSelecLinha2;   
       		//x.onclick = SelecQuant2;
		
			//w.onclick = DeleteServ(codservico,codfrente,codorcamento);
			//w.onclick = function(){ DeleteServ(codservico,codfrente,codorcamento,this); }

			//w.id = "cb" + item;
			//w.name = "cb" + item + "_" + codservico;
			//w.onclick = function(){ sG(this); }


      		}

    		if (nivel=="G")
      		{
			//-----------w.onclick = function(){ DeleteGrupo(codfrente,item,codorcamento,this); }
      		}

		if (nivel=="SG")
      		{
			//-----------w.onclick = function(){ DeleteSubGrupo(codfrente,item,codorcamento,this); }
      		}

		
		if (nivel == "S") {
			o.innerHTML="<input type=\"text\" style=\"text-align:right\" unm=\""+ document.getElementById('ServRetorno').rows[0].cells[4].innerHTML + "\" codserv=\""+codservico + "\" name=\"quant"+ codservico + document.getElementById('ServRetorno').rows[0].cells[1].innerHTML +"\" size=\"12\" onclick=\"javascript:this.focus();this.select();\" onKeyUp=\"contacasas(event,this)\" onKeyPress=\"return alteraquant(event,this,document.fplan.p" + document.getElementById('ServRetorno').rows[0].cells[1].innerHTML + ",document.fplan.t" + document.getElementById('ServRetorno').rows[0].cells[1].innerHTML + "," + codorcamento + "," + document.getElementById('ServRetorno').rows[0].cells[1].innerHTML + ")\" value=\"" + document.getElementById('ServRetorno').rows[0].cells[5].innerHTML + "\">";
			o.style.textAlign = "right";
			p.innerHTML="<input type=\"text\" style=\"text-align:right;border:none;\" size=\"14\" readonly name=\"p"+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML +"\" value=\"" + document.getElementById('ServRetorno').rows[0].cells[6].innerHTML + "\">";
			p.style.textAlign = "right";
			q.innerHTML="<input type=\"text\" style=\"text-align:right;border:none;\" size=\"14\" readonly name=\"t"+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML +"\" value=\"0,00\">";
			q.style.textAlign = "right";
			r.innerHTML="&nbsp";
			//t.innerHTML="<input name=\"origem\" type=\"radio\" value=\""+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML +"\" onClick=\"javascript:window.fplan.origem2.value=this.value; window.fplan.origemtipo.value='S'; window.fplan.origemgrupo.value='" + codservico.substring(0,2) + "';window.fplan.origemsubgrupo.value='"+ codservico.substring(0,4) +"';window.fplan.origemservico.value='"+ codservico +"';\" title=\"Mover - Origem\">&nbsp;<img src=\"img/sd.gif\" border=\"0\" title=\"Mover - Destino\" onClick=\"window.defaultStatus='Movendo...';return mover("+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML+","+ codorcamento +",'S','"+ grupoatual +"','"+ subgrupoatual +"');\" style=\"cursor:pointer\">";
		}
		else{
			o.innerHTML="&nbsp";
			p.innerHTML="&nbsp";
			q.innerHTML="&nbsp";

			if (nivel == "G"){
				r.innerHTML="<img src=\"img/subgrupoY.gif\" style=\"cursor: hand\" border=\"0\" onclick=\"javascript:findPosX(this);findPosY(this);preenchecombonivel('"+ codservico +"','SG',null,this.parentNode.parentNode.rowIndex+1,"+ codorcamento +",'"+ item + "',null);\">";
				r.innerHTML=r.innerHTML + "&nbsp;&nbsp;&nbsp;&nbsp;";
				
				//if ((GM == "") || (GM == null) || (GM == "undefined")){
					//r.innerHTML=r.innerHTML + "<img src=\"img/GMY.gif\" id=\"imgGM"+ codfrente +"\" style=\"cursor: hand\" alt=\"Inclus�o de Grupo de Mercadorias\" border=\"0\"  onclick=\"javascript:findPosX(this);findPosY(this);GrpMercad(this.parentNode.parentNode.rowIndex," + codorcamento + ",'"+ codfrente +"');\">";
				//}else{
				//	r.innerHTML=r.innerHTML + "<img src=\"img/GM2Y.gif\" id=\"imgGM"+ codfrente +"\" title=\""+ GM +"\" style=\"cursor: hand\" border=\"0\"  onclick=\"javascript:findPosX(this);findPosY(this);GrpMercad(this.parentNode.parentNode.rowIndex," + codorcamento + ",'"+ codfrente +"');\">";
				//}


				//r.innerHTML = r.innerHTML + "&nbsp; <img src=\"img/servicoX.gif\" style=\"cursor: hand\" border=\"0\" onclick=\"javascript:MontaLink('" + codservico + "','S'," + is_i0 + ",this.parentNode.parentNode.rowIndex+1," + codorcamento + ",'" + item + "',this);\">";
				//t.innerHTML="<input name=\"origem\" type=\"radio\" value=\""+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML +"\" onClick=\"javascript:window.fplan.origem2.value=this.value; window.fplan.origemtipo.value='G'; window.fplan.origemgrupo.value='" + codservico.substring(0,2) + "';window.fplan.origemsubgrupo.value='"+ codservico.substring(0,4) +"';window.fplan.origemservico.value='"+ codservico +"';\" title=\"Mover - Origem\">&nbsp;<img src=\"img/sd.gif\" border=\"0\" title=\"Mover - Destino\" onClick=\"window.defaultStatus='Movendo...';return mover("+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML+","+ codorcamento +",'G','"+ grupoatual +"','"+ subgrupoatual +"');\" style=\"cursor:pointer\">";
			}

			if (nivel == "SG"){
				r.innerHTML = "<img src=\"img/servicoY.gif\" style=\"cursor: hand\" border=\"0\" onclick=\"javascript:findPosX(this);findPosY(this);MontaLink2('" + codservico + "','S'," + is_i0 + ",this.parentNode.parentNode.rowIndex+1," + codorcamento + ",'" + item + "');\">";
				r.innerHTML=r.innerHTML + "&nbsp;&nbsp;&nbsp;&nbsp;";
				
				//if ((GM == "") || (GM == null) || (GM == "undefined")){
				//	r.innerHTML=r.innerHTML + "<img src=\"img/GMY.gif\" id=\"imgGM"+ codfrente +"\" style=\"cursor: hand\" alt=\"Inclus�o de Grupo de Mercadorias\" border=\"0\"  onclick=\"javascript:findPosX(this);findPosY(this);GrpMercad(this.parentNode.parentNode.rowIndex," + codorcamento + ",'"+ codfrente +"');\">";
				//}else{
				//	r.innerHTML=r.innerHTML + "<img src=\"img/GM2Y.gif\" id=\"imgGM"+ codfrente +"\" title=\""+ GM +"\" style=\"cursor: hand\" border=\"0\"  onclick=\"javascript:findPosX(this);findPosY(this);GrpMercad(this.parentNode.parentNode.rowIndex," + codorcamento + ",'"+ codfrente +"');\">";
				//}
				//t.innerHTML="<input name=\"origem\" type=\"radio\" value=\""+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML +"\" onClick=\"javascript:window.fplan.origem2.value=this.value; window.fplan.origemtipo.value='SG'; window.fplan.origemgrupo.value='" + codservico.substring(0,2) + "';window.fplan.origemsubgrupo.value='"+ codservico.substring(0,4) +"';window.fplan.origemservico.value='"+ codservico +"';\" title=\"Mover - Origem\">&nbsp;<img src=\"img/sd.gif\" border=\"0\" title=\"Mover - Destino\" onClick=\"window.defaultStatus='Movendo...';return mover("+ document.getElementById('ServRetorno').rows[0].cells[1].innerHTML+","+ codorcamento +",'SG','"+ grupoatual +"','"+ subgrupoatual +"');\" style=\"cursor:pointer\">";
			}

			r.style.textAlign = "center";
		}

		
		s.style.textAlign = "center";
		//t.innerHTML="&nbsp";
									
		if(servAtual<servs.length)setTimeout("insRows("+GM+",'"+LC116+"','"+NBS+"')",10);
}}

               comboServ.send(codorcamento);

}


//-----------------------------------------------------------------------------------------------------------------------------

function AtualizaGM(linha,descr,cod,codfrente,codorcamento){
	var aaa = createXMLHTTP();
	var d = new Date();
	
	//alert(linha+" / "+descr+" / "+cod+" / "+codfrente+" / "+codorcamento)

	aaa.open("get", "Ajax/plan_gm_sql.asp?cod="+ cod +"&codfrente="+ codfrente +"&codorcamento="+ codorcamento +"&dt="+d.getTime(), false); 
	aaa.send(cod);

	//alert(linha);

	for (i=linha;i<=document.getElementById("PLAN_TABELA").rows.length-1;i++)
          {
	    //alert(document.getElementById('PLAN_TABELA').rows[i].cells[1].getAttribute('codlinha'));

		codlinha = document.getElementById('PLAN_TABELA').rows[i].cells[1].getAttribute('codlinha');

		if (codfrente.substring(2,8) == "000000"){
			document.getElementById("imgGM"+codfrente).src = "img/GM2Y.gif";
			document.getElementById("imgGM"+codfrente).setAttribute("GM", descr);

			if (codfrente.substring(0,2) == codlinha.substring(0,2)) {
				if (codlinha.substring(6,8) == "00") {
					document.getElementById("imgGM"+codlinha).src = "img/GM2Y.gif";
					document.getElementById("imgGM"+codlinha).setAttribute("GM", descr);
				}
			} else {break;}
		}
		else if (codfrente.substring(4,8) == "0000"){
			document.getElementById("imgGM"+codfrente).src = "img/GM2Y.gif";
			document.getElementById("imgGM"+codfrente).setAttribute("GM", descr);

			if (codfrente.substring(0,4) == codlinha.substring(0,4)) {
				if (codlinha.substring(6,8) == "00") {
					document.getElementById("imgGM"+codlinha).src = "img/GM2Y.gif";
					document.getElementById("imgGM"+codlinha).setAttribute("GM", descr);
				}
			} else {break;}
		}
		else if (codfrente.substring(6,8) == "00"){
			document.getElementById("imgGM"+codfrente).src = "img/GM2Y.gif";
			document.getElementById("imgGM"+codfrente).setAttribute("GM", descr);
		}
          }
	
	//var outraJanela =  window.open("Ajax/plan_gm_sql.asp?cod="+ cod +"&codfrente="+ codfrente +"&codorcamento="+ codorcamento +"&dt="+d.getTime(),"","toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes,copyhistory=no");

	//window.location.reload();

}


//-----------------------------------------------------------------------------------------------------------------------------

function InsereServDIRETO(cod,codfrente,codorcamento){
	var aaa = createXMLHTTP();
	var d = new Date();

	aaa.open("get", "Ajax/plan_Insereserv_sql.asp?cod="+ cod +"&codfrente="+ codfrente +"&codorcamento="+ codorcamento +"&dt="+d.getTime(), false); 
	aaa.send(cod);

	window.location.reload();

}

//-----------------------------------------------------------------------------------------------------------------------------

function InsereServDIRETO2(codfrente,codorcamento){

	var aaa = createXMLHTTP();
	var d = new Date();
	var pagAtual = window.location.href;

	if (pagAtual.match(/#/)){
		pagAtual = pagAtual.substring(0,pagAtual.length-9);
	}

	if (pagAtual.match(/&ni=/)){
		pagAtual = pagAtual.substring(0,pagAtual.length-12);
	}

	for(i=0;i<document.getElementById('ps').rows.length;i++){

		codservcomp = document.getElementById('ps').rows[i].cells[0].getAttribute('codservcomp');
		
		if (document.getElementById("is_"+codservcomp.substring(0,9)).checked == true){
			//alert("cod="+ codservcomp +"&codfrente="+ codfrente +"&codorcamento="+ codorcamento);
			aaa.open("get", "Ajax/plan_Insereserv_sql.asp?cod="+ codservcomp +"&codfrente="+ codfrente +"&codorcamento="+ codorcamento +"&dt="+d.getTime(), false); 
			aaa.send(codservcomp);

		}

	}
	//alert(window.location.href);
	//window.location.reload(true);
	
	//window.location.replace("inicio.asp");
	window.location.replace(pagAtual + "&ni=" + codfrente);


}



//-----------------------------------------------------------------------------------------------------------------------------
function InsereServ(cs,cf,co,cun,linha,nivel,descr,tipo,unm,GM,LC116,NBS){
	var aaa = createXMLHTTP();
	var d = new Date();
		
	if (descr != ""){
			
		if (nivel == "S"){
			//alert(NBS);
	        	aaa.open("get", "Ajax/plan_servico_sqlX.asp?codservico="+ cs.substring(1,9) +"&unid="+ unm +"&codfrente="+ cf +"&codorcamento="+ co +"&Tipo=I&codUN="+cun+"&LC116="+LC116+"&NBS="+NBS+"&dt="+d.getTime(), false); 
		}

		
		//alert("Ajax/plan_grupo_sqlX.asp?codservico="+ cs +"&codfrente="+ cf +"&codorcamento="+ co +"&Tipo=I&codUN="+cun+"&NomeSubFrente="+ descr);
		if (nivel == "G"){
			aaa.open("get", "Ajax/plan_grupo_sqlX.asp?codservico="+ cs +"&codfrente="+ cf +"&codorcamento="+ co +"&Tipo=I&codUN="+cun+"&NomeSubFrente="+ descr + "&GM=" + GM +"&dt="+d.getTime(), false); 
		}
	
		if (nivel == "SG"){
			aaa.open("get", "Ajax/plan_subgrupo_sqlX.asp?codservico="+ cs +"&codfrente="+ cf.substring(0,2) + "0000&codorcamento="+ co +"&codsubfrente="+ cf +"&Tipo=I&codUN="+cun+"&NomeSSubFrente="+ descr + "&GM=" + GM +"&dt="+d.getTime(), false);
			//alert("Ajax/plan_subgrupo_sqlX.asp?codservico="+ cs +"&codfrente="+ cf.substring(0,2) + "0000&codorcamento="+ co +"&codsubfrente="+ cf +"&Tipo=I&codUN="+cun+"&NomeSSubFrente="+ descr + "&GM=" + GM);
		}


	        aaa.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

	        aaa.onreadystatechange=function(){
        	                  if (aaa.readyState==4){
						
			RetornaServ(cs,cf,co,cun,linha,nivel,tipo,GM,LC116,NBS);
		
			servAtual++;
			is_linha++;
	
			//if (aaa.status==200){
				//if(servAtual<servs.length)setTimeout("insRows()",10);
			//}

		//Coloca o conte�do da consulta na DIV da planilha
        	      // document.all.divComboNivel.innerHTML = comboNivel.responseText;
			}}

	                 aaa.send(cs);   
	} 
	else{ alert("A descri��o n�o pode estar vazia!"); }            
}


function insRows (GM,LC116,NBS){
		//alert(LC116);
	if (servAtual < servs.length){
		//alert(servs[servAtual]+" - "+is_codfrente+" - "+is_codorcamento+" - "+is_codun+" - "+is_linha+" - "+is_nivel+" - "+descrs[servAtual]+" - "+is_tipo);
		InsereServ(servs[servAtual],is_codfrente,is_codorcamento,is_codun,is_linha,is_nivel,descrs[servAtual],is_tipo,unids[servAtual],GM,LC116,NBS);
	}
}