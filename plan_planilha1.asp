<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%Session("FiltroPlan") = ""%>

<html>
<head>
<title>Planilha de orçamento</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>




<script LANGUAGE="JavaScript">
//---------------------------------------------------------------------------------------------------
<!--#include file="include/EstaVazio.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/DuplicaCaracteres.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/substituir.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="Ajax/ajax.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/EMesAno.js"-->
//---------------------------------------------------------------------------------------------------
<!--#include file="include/SoNum.js"-->
//--------------------------------------------------------------------------------------------------


jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
});

//---------------------------------------------------------------------------------------------------

function wopen(page,janela)
{
	var outraJanela =  window.open(page,janela,"toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes,copyhistory=no");
}

//---------------------------------------------------------------------------------------------------

function marcardesmarcar(obj){
    $(".marcar").each(
        function() {
            $(this).prop("checked", obj.checked);
        }
    );
}

//---------------------------------------------------------------------------------------------------

function incluirUsuarios(co){
    $(".marcar").each(
        function() {
          if (this.id != "idmestre"){
             if (this.checked == true){
                //alert(this.value+" - "+document.getElementById("opc"+this.value).checked);
                $.post("plan_acesso_planilha.asp", { tipo: "INC", codusuario: this.value, codorcamento: co, edicao:  document.getElementById("opc"+this.value).checked});
             } 
          }
        } 
    );
    
    setTimeout(function(){ document.location.reload(true); }, 1000);
}

//---------------------------------------------------------------------------------------------------

//Tela com os usuários da unidade
function Usuarios(codun,div)
{   //alert(div);
    if (codun != "") {
        var u = createXMLHTTP();
        
    		//document.all.divUsuarios.innerHTML = "<img src='img/loading.gif' border='0' width='90'>";
    	 
                   u.open("post", "Ajax/usuarios_lista.asp?codun="+codun, true); 
    
                   u.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    
                   u.onreadystatechange=function(){
                              if (u.readyState==4){
    
                                	//Coloca o conteúdo da consulta na DIV da planilha
                                		//document.all.divUsuarios.innerHTML = u.responseText;
                                		
                                		document.getElementById(div).innerHTML = u.responseText;
    
                              }
                  }
    
                                u.send(codun);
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
  
  PosX = curleft;
	return curleft;
}

//---------------------------------------------------------------------------------------------------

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

   
//---------------------------------------------------------------------------------------------------

function IncluirAlterar(form,imp)
{
  
	if ( imp == false )
	   	{
	   	   if (EstaVazio(form.Descricao.value))
              { alert("Preencha o campo \"Objeto da planilha\"");return false; }
      }
      
  document.fplan.txtunidadm.value = document.fplan.txtadm.options[document.fplan.txtadm.selectedIndex].text;
	
  if ( form.CodTipoOrcamento.options[form.CodTipoOrcamento.selectedIndex].value == "" )
	   	{alert("Preencha o campo \"Orçamento de\"");return false;}
	else if ( EstaVazio(form.DataI0.value) )
		{alert("Preencha o campo \"DataI0\"");return false;}
	else if (! EMesAno(form.DataI0.value) )
		{alert("Informe \"DataI0\" no formato \"mm/aaaa\"");return false;}
	else {
	   if ( imp == false )
  	     { form.Descricao.value = DuplicaCaracteres(form.Descricao.value,"'"); }
  	form.submit();
  	return true;
  	
	}
}

//---------------------------------------------------------------------------------------------------

function IncluirAlterarFrente(form)
{
	if ( EstaVazio(form.NomeFrente.value) )
	   	{alert("Preencha o campo \"Nome da frente\"");return false;}
	form.NomeFrente.value = DuplicaCaracteres(form.NomeFrente.value,"'");
	return true;
}

//---------------------------------------------------------------------------------------------------

function Limpar(form)
{
	return true;
}

//---------------------------------------------------------------------------------------------------

function ExcluirANTIGO(licitnull)
{
	if (licitnull == "n"){
		alert("A planilha não pode ser excluída. Exclua a contratação associada!");
		return false;
		}
	else{
		if (confirm ("Deseja realmente excluir essa planilha?")){
		  document.excluirorcamento.submit();
			return true;}
		else
			return false;
		}
}

</script>



<% 'Carga de variáveis que serão utilizadas no programa %>
<% Controle			= Request("Controle") %>
<% ControleFrente	= Request("ControleFrente") %>

<% CodOrcamento		= Request("CodOrcamento") %>
<% CodFrente		= Request("CodFrente") %>
<% CodUN			= Session("codUN") %>
<% modo				= Request("modo") %>

<%Session("VoltarPlan") = "plan_planilha1.asp?codorcamento="&Codorcamento%>

<% 'Tratamento de mensagens de retorno para orçamento %>

<% If Controle <> "" Then %>
    	<% 
          If Controle = "I" Then 
        		 Controle = "Planilha de orçamento incluída com sucesso!" 
        		 Acao = "Inclusão"
      		   <!--<script>window.open("Log_1.asp?x=I","LogW")</script>-->
    	    End If 
      %>
    	
    	<% If Controle = "A" Then %>
    		  <% 
            Controle = "Planilha de orçamento alterada com sucesso!"
            Acao = "Alteração" 
          %>
    		  <!--<script>wopen("log_1.asp?x=A","LogW")</script>-->
    	<% End If %>
    	<% If Controle = "E" Then %>
    		<% Controle = "Planilha de orçamento excluída com sucesso!" %>
    		  <!--<script>window.open("Log_1.asp?x=E","LogW")</script>-->
    	<% End If %>
    	<% If Controle = "P" Then %>
    		  <% Controle = "Houve um problema na exclusão da planilha de orçamento!!!" %>
    	<% End If %>
    	
<% End If %>
                                    


</head>


<body <% If Controle <> "" Then %> onload='$("#modalAviso").modal("show");' <%end if%> >

<%if Codorcamento="" then 
	session("foivoce")="" 
	session("FoiVoceSE")="" 
	end if%>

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

    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
    <div style="position: fixed; right: 20px; top: 100px; background-color:#fff;width: 8%;align:center;height: 15%;margin: auto;border-radius:20px;box-shadow: 5px 5px 5px #999;">
        <div class="dropdown dropstart" align="center" style="font-size:13px;">
            <b>LEGENDA</b> <br><br>
            <img src="img/edicao.png"> &nbsp;  Edição 
            <br><br>
            <img src="img/leitura.png"> &nbsp;  Leitura 
        </div>   
        <br>
    </div>
    
    <div style="background-color:#fff;width: 70%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Planilha para Orçamento
        </div>
        
        
        <div style="background-color:#fff;padding: 5px;width: 100%;align:center;height: 90%;margin: auto;">
        
            <table width="100%" border="0" align="center">
                <tr><td>
                <table width="95%" border="0" cellpadding="0" cellspacing="0" align="center">
                      <tr> 
                            	<td colspan="3">	
                              		<p><font face="Arial, Helvetica, sans-serif" size="4" color="#330099"><i>
                                  		<%
                                    			if modo = "importar" then
                                    				  Response.Write("<br>Importação de planilha")
                                    			end if
                                    			
                                    			if modo = "importarproj" then
                                    				  Response.Write("<br>Importação de planilha projeto")
                                    			end if
                                  		%>
                              		</i></font></p>
                            	</td>
                      </tr>
                
                <tr>
                	<td>
                		<!-- FORMULÁRIO PRINCIPAL DE ORÇAMENTOS -->
                		<form name="fplan" action="plan_orcamento_sql.asp" name="incluiralterarorcamento">
                		
                
                      		<% If CodOrcamento <> "" Then %>
                      		          <div>   <!--style="border-style: solid;width: 100%;align:center;padding: 2px;height: 40px;margin: auto;-webkit-border-radius:15px;"-->

                                    		<table width="100%" border="0" cellpadding="0" cellspacing="0" align="center">
                                    		        
                                            		<tr>
                                            		
                                                			<td align="center" width="50%">
                                                          <div class="dropdown">
                                                                <button class="btn btn-dark btn-lg btn-block dropdown-toggle" style="height: 35px; width: 200px !important;font-size:14px;" type="button" id="dropdownMenuButton" data-bs-toggle="dropdown" aria-expanded="false">
                                                                    V I S U A L I Z A Ç Õ E S
                                                                </button>
                                                                <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton" style="background-color: #FFFFE0;">
                                                                    <li><a class="dropdown-item" href="#" onclick="javascript:wopen('orc_resumoservicos_lis.asp?CodOrcamento=<% =CodOrcamento %>&TipoPrint=0','resumoservicos');">Servicos</a></li>
                                                                    <li><a class="dropdown-item" href="#" onclick="javascript:wopen('orc_resumofrentes_lis.asp?CodOrcamento=<% =CodOrcamento %>&TipoPrint=0','resumofrentes');">Frentes</a></li>
                                                                    <li><a class="dropdown-item" href="#" onclick="javascript:wopen('orc_resumogrupos_lis.asp?CodOrcamento=<% =CodOrcamento %>&TipoPrint=0','resumogrupos');">Grupos</a></li>
                                                                    <li><a class="dropdown-item" href="#" onclick="javascript:wopen('orc_participacaoservicos_lis.asp?CodOrcamento=<% =CodOrcamento %>','participacaoservicos');">Participação</a></li>
                                                                </ul>
                                                          </div>
                                                      </td>
                                                      
                                                      <td align="center" width="50%">
                                                          <div class="dropdown">
                                                                <button class="btn btn-dark btn-lg btn-block dropdown-toggle" style="height: 35px; width: 200px !important;font-size:14px;" type="button" id="dropdownMenuButton2" data-bs-toggle="dropdown" aria-expanded="false">
                                                                    O P Ç Õ E S
                                                                </button>
                                                                <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton2" style="background-color: #FFFFE0;">
                                                                    <li><a class="dropdown-item" href="orc_servicoespecial_alt.asp?CodOrcamento=<%=CodOrcamento%>">Serviços Especiais</a></li>
                                                                    <li><a class="dropdown-item" href="#" onclick="javascript:window.location = 'plan_planilha3.asp?codorcamento='+ <%=codorcamento%> + '&filtro=000000'">Planilha</a></li>
                                                                </ul>
                                                          </div>
                                                      </td>
                                            			
                                            		</tr>
                                        </table>
                                    </div> 
                                    
                                        		
                                      			<% 
                                                  SQL = "EXECUTE pesOrcamento " & CodOrcamento 
                                      			  Set RS = CONN.Execute(SQL) 
                                      			
                                      			  CodTipoOrcamento = RS("CodTipoOrcamento")
                                      			  CodNivelDificuldade = RS("CodNivelDificuldade")
                                      			  Descricao = Replace(RS("Descricao"),"""","POLL") 
                                      			  DataI0 = RS("DataI0") 
                                      			  CodDono = RS("CodCriador")
                                      			
                                      			  DataI0 = Right(DataI0,2) & "/" &  Left(DataI0,4) 
                                      			  Admin = rs("CodAdmin")
                                      			  UNCria = rs("CodUN")
                                      			  UNLicit = rs("CodUNLicit")
                                                  ObrasSEng = rs("ObrasSEng")
                                                  
                                                  ID_Grupo = RS("ID_Grupo")
                                                %>
                                      			
                                      			<input type="Hidden" name="CodOrcamento" value="<% =CodOrcamento %>">
                                      			
                                      			<% LicitNull = IsNull(RS("CodLicitacao"))%>
                                      			
                                      			<%if (LicitNull = true) then
                                      				  TemLicit = "'s'"
                                      			else
                                      				  TemLicit = "'n'"
                                      			end if%>
                                      			
                      			<%end if%>
                      			
                      		
                      <HR>
                      
                          <table width="100%" border="0" align="center">
                          		<tr height="35px"> 
                          			   <td width="25%">
                          			       Unidade criadora:
                          			   </td>
                          			   <td align="left" width="43%">
                          			        <% 
                                            If CodOrcamento <> "" Then
                    						     SQL = "EXECUTE pesUnidadeNegocio " & UnCria
                    						else
                    						     SQL = "EXECUTE pesUnidadeNegocio " & CodUN
                    					    end if
                            					      
                            				Set RS = CONN.Execute(SQL) 
                                        %>
                                        
                            						<% =Left(RS("Nome"),40) %>
                            						
                            						<% RS.Close %>
                          			   </td>
                          			   
                          			   <td rowspan="7" width="32%">
                          			   
                          			       <% If CodOrcamento <> "" Then %>
                          			   
                                			       <div align="center" style="background-color:#ffffe0;width: 100%;padding: 5px;align:center;height: 100%;margin: auto;-webkit-border-radius:20px;">
                                			       
                                    			       <h7>Usuários (de outras unidades) com acesso à esta planilha</h7>
                                    			       <%
                                    			        sql = "select u.nome, un.Nome as unid, ou.codusuario, ou.codorcamento, ou.edicao from Orcamento_Usuarios ou"
                                                        sql = sql & " inner join Usuario u ON ou.codusuario=u.codusuario"
                                                        sql = sql & " inner join UnidadeNegocio un ON u.CodUN=un.CodUN"
                                                        sql = sql & " where ou.codorcamento=" & CodOrcamento
                                                        sql = sql & " order by u.nome"
                                                        
                                        					set rsuaut = conn.Execute(sql)
                                        					%>
                                            					
                                    			       <ul align="left" class="list-group" style="width: 100%;height: 180px;overflow-y: scroll;font-size:11px;">
                                    			          <%do while not rsuaut.eof%>
                                    			               <div class="row" style="width: 100%;">
                                    			               
                                    			                   <div class="col-10"> 
                                            			               <li class="list-group-item" style="height: 20px;padding-top: 0 !important;padding-right: 0 !important;padding-left: 5 !important;">  
                                                                      <img src="img/excluir2.png" width="11px" style="cursor: hand;" onclick='$.post("plan_acesso_planilha.asp", { tipo: "EXC", codusuario: "<%=rsuaut("codusuario")%>", codorcamento: "<%=rsuaut("codorcamento")%>" });setTimeout(function(){ document.location.reload(true); }, 1000);'> 
                                                                      &nbsp; <%=Left(UCase(rsuaut("nome")),20)%>... (<%=rsuaut("unid")%>)
                                                                      
                                                                 </li>  
                                                             </div>
                                                             
                                                             <div class="col-2">
                                                                 <% if rsuaut("edicao") then %>
                                                                     <div class="form-check form-switch">
                                                                       <input class="form-check-input" class="opc" type="checkbox" id="opc<%'=objuser("codusuario")%>" checked onchange='$.post("plan_acesso_planilha.asp", { tipo: "ALT", codusuario: "<%=rsuaut("codusuario")%>", codorcamento: "<%=rsuaut("codorcamento")%>", edicao: "false" });'>
                                                                     </div>
                                                                 <%else%>
                                                                     <div class="form-check form-switch">
                                                                       <input class="form-check-input" class="opc" type="checkbox" id="opc<%'=objuser("codusuario")%>" onchange='$.post("plan_acesso_planilha.asp", { tipo: "ALT", codusuario: "<%=rsuaut("codusuario")%>", codorcamento: "<%=rsuaut("codorcamento")%>", edicao: "true" });'>
                                                                     </div> 
                                                                 <% end if %> 
                                                             </div>
                                                             
                                                         </div>
                                                         
                                                				 <%rsuaut.movenext%>
                                                				 
                                            				<%loop%> 
                                                 </ul>
                                                 
                                                 <div align="center"><button type="button" class="btn btn-primary btn-sm" onclick='$("#modalUsers").modal("show");'>Incluir usuários</button></div>
                                                 
                                             </div>
                                       
                                       <%end if%>
                                       
                          			   </td>
                          		</tr>
                          		
                          		<tr height="35px"> 
                      			       <td>
                      			           DataI0:
                      			       </td>
                      			       <td style="padding: 0px">
                      			           <%
                                      	set rsi0 = Server.CreateObject("ADODB.Recordset") 
                                      	set rsi0=conn.execute("select distinct anomes from banco.dbo.fechamentomes where status='F' order by anomes desc")
                                      	%>
                                      
                                      <%if CodOrcamento="" then%>
                                      
                                          	<input type="text" name="DataI0" value="" maxlength="7" size="7" onkeypress="return SoNum(event);">
                                          	<select name="DataI0Lista" style="max-width:5%;height: 3.7vh;" onChange="javascript:document.fplan.DataI0.value = document.fplan.DataI0Lista.value;">
                                                      <%
                                                      do while not rsi0.EOF
                                                      %>
                                                          <option value="<%=right(rsi0("anomes"),2) &"/"& left(rsi0("anomes"),4)%>"><%=right(rsi0("anomes"),2) &"/"& left(rsi0("anomes"),4)%></option>
                                                          <%rsi0.movenext%>
                                                      <%loop%>
                                                      <%rsi0.Close%>
                                          	</select>
                                          	
                                          	<script>
                                          	  //document.fplan.DataI0Lista.selectedIndex = "1"; 
                                          		document.fplan.DataI0.value = document.fplan.DataI0Lista.value;
                                          	</script>
                                          	
                                          	<!-----------------------
                                          	<img src="img/atencao.gif" class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Se for utilizar preços do banco TEV, selecione o i0 na lista, caso contrário digite o i0 no campo ao lado.">
                                          	------------------------->
                                          	
                                      <%else%>
                                      
                                            <input type="text" name="DataI0" value="<%=Datai0%>" maxlength="7" readonly="true">
      
                                      <%end if%>
                      			       </td>
                      			  </tr>
                          		
                          		<tr height="35px"> 
                      			       <td>
                      			           Unidade Adm. do Contrato:
                      			       </td>
                      			       <td>
                      			            <%
                              					set rsadm = conn.Execute("select codun,codigo from unidadenegocio where ativa=1 order by codigo")
                              					%>
                              					<input type="Hidden" name="txtunidadm" value="">
                              					
                              					<select name="txtadm" style="width:170px;">
                                  					<%do while not rsadm.eof%>
                                      					<option value="<%=rsadm("codun")%>" <%if rsadm("codun") = Admin then response.Write(" selected") end if%>><%=rsadm("codigo")%></option>
                                      					<%rsadm.movenext%>
                                  					<%loop%>
                                  					<%rsadm.close%>
                              					</select>
                              					
                      			       </td>
                          		</tr>
                          		
                          		<tr height="35px"> 
                      			       <td>
                      			           Unidade Resp. pela Contratação: *
                      			       </td>
                      			       <td>
                      			           <%
                              				 set rslic = conn.Execute("select distinct un.codun, un.codigo from unidadenegocio un inner join usuario u ON u.codun=un.codun where u.codgrupousuario=3 and un.ativa=1 order by un.codigo")
                              				 %>
                            					 <select name="txtlic" style="width:170px;">
                                					  <option value="0"></option>
                                						<%do while not rslic.eof%>
                                							 <option value="<%=rslic("codun")%>" <%if rslic("codun") = UNLicit then response.Write(" selected") end if%>><%=rslic("codigo")%></option>
                                						<%rslic.movenext
                                						loop
                                						rslic.close%>
                            					 </select>
                              					

                      			       </td>
                          		</tr>
                          		
                          		<%if modo <> "importarproj" then%>
                              		<tr height="35px"> 
                          			       <td>
                          			           Objeto da planilha:
                          			       </td>
                          			       <td>
                          			           <input type="Text" name="Descricao" value="<%=Descricao%>" size="50" maxlength="255">
                                    			 <script>document.fplan.Descricao.value = document.fplan.Descricao.value.replace(/POLL/gi,'"')</script>
                          			       </td>
                              		</tr>
                          		<%end if%>
                          		
                          		<tr height="35px"> 
                      			       <td>
                      			             Orçamento de:
                      			       </td>
                      			       <td>
                      			             <select name="CodTipoOrcamento">
                                  								
                            								<% SQL = "EXECUTE lisTipoOrcamento" %>
                            								<% Set RS = CONN.Execute(SQL) %>
                            								
                            								<% If not RS.Eof Then %>
                                									<% Do While not RS.Eof %>
                                    										<option value="<% =RS("CodTipoOrcamento") %>" <% If RS("CodTipoOrcamento") = CodTipoOrcamento Then %> selected <% End If %>><% =Left(RS("Nome"),40) %></option>
                                    										<% RS.MoveNext %>
                                									<% Loop %>
                                									<% RS.Close %>
                            								<% End If %>
                        								
                        								</select>
                      			       </td>
                          		</tr>
                          		
                          		<tr height="35px"> 
                      			       <td>
                      			           Grau de Complexidade:  
                      			       </td>
                      			       <td>
                      			           <select name="NivelDificuldade">
                            									<% SQL = "EXECUTE lisNiveisDificuldade" %>
                            									<% Set RS = CONN.Execute(SQL) %>
                            									<% If not RS.Eof Then %>
                                										<% Do While not RS.Eof %>
                                  											<option value="<% =RS("CodNivelDificuldade") %>" <%if CodNivelDificuldade = RS("CodNivelDificuldade") then%> selected<%end if%>><% =RS("CodNivelDificuldade") %></option>
                                  									<% RS.MoveNext %>
                                										<% Loop %>
                                										<% RS.Close %>
                            									<% End If %>
                      									</select>
                      									
                      								<a href="javascript:wopen('http://delibera.sabesp.com.br/delibera/delibera.nsf/UNID-READ/935D92DC4294A9F883257799005B7C19?OpenDocument')">Consultar D.D. 0393/10</a>
                      								<img src="img/Interrog.png" width="15px"  class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Copie o link e o utilize no Internet Explorer, caso não funcione.">
                      			       </td>
                          		</tr>
                               
                                <!-----------
                                <tr>
                      			       <td>
                      			               Obras e Serv. de Engenharia &nbsp; <img src="img/Interrog.png" width="15px"  class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Com esta opção marcada (em azul) os fornecedores deverão informar o custo (sem bdi), bdi, fonte e data-base dos valores.">
                      			       </td>
                                                
                                       <td>
                      			              <div class="col-2">
                                                   <div class="form-check form-switch">
                                                        <input class="form-check-input" class="obras" type="checkbox" name="checkobras" id="checkobras"  <% if ObrasSEng then %> checked<% end if %>>
                                                   </div>
                                              </div>
                                                      
                      			       </td>
                                       
                      			</tr>
                                --------------->
                                
                                
                                
                                
                                <% If ((CodOrcamento <> "") and (session("codusuario") = 1)) Then %>
                                
                                    <%
                                        SQL = "select CodOrcamento, Left(Descricao,40) as Descr" 
                                        SQL = SQL & " from Orcamento"
                                        SQL = SQL & " where CodLicitacao is null and (CodUN = "& CodUN &" or codadmin = "& CodUN &")"
                                        
                                        set rsOrcs=Server.CreateObject("ADODB.Recordset") 
                                      	set rsOrcs=conn.execute(SQL)
                                        
                                        orcAux = 0
                                        
                                        if ID_Grupo <> 0 then
                                            set rsiG=Server.CreateObject("ADODB.Recordset") 
                                      	    set rsiG=conn.execute("select codorcamento from Orcamento_Grupo where id_grupo=" & ID_Grupo & " and tipo='AX'")
                                            orcAux = rsiG("codorcamento")
                                            rsiG.Close
                                            Set rsiG = Nothing
                                        end if
                                        
                                        
                                        'Fecha a conexão e reabre, filtrando as planilhas que já estão associadas, exceto a da própria planilha aberta
                                        rsOrcs.Close
                                        SQL = "select CodOrcamento, Left(Descricao,40) as Descr" 
                                        SQL = SQL & " from Orcamento"
                                        SQL = SQL & " where CodLicitacao is null and (CodUN = "& CodUN &" or codadmin = "& CodUN &")"
                                        if orcAux > 0 then
                                            SQL = SQL & " and not CodOrcamento IN (select codorcamento from Orcamento_Grupo where codorcamento <> "& orcAux &")"
                                        else
                                            SQL = SQL & " and not CodOrcamento IN (select codorcamento from Orcamento_Grupo)"
                                        end if
                                        SQL = SQL & " order by CodOrcamento desc"
                                        
                                      	set rsOrcs=conn.execute(SQL)
                                    %>
                                    
                                    <tr>
                      			       <td>
                                            Planilha Auxiliar     
                                       </td>
                                       
                                       <td>
                                            <input type="hidden" name="ID_Grupo" value="<%=ID_Grupo%>">
                                            <select name="codOrcAux">
                                                    <option value="0">Nenhuma</option>
                                                      <%
                                                      do while not rsOrcs.EOF
                                                      %>
                                                          <option value="<%=rsOrcs("codorcamento")%>" <%if orcAux > 0 then if orcAux = rsOrcs("codorcamento") then response.write(" selected") end if end if%> ><%=rsOrcs("codorcamento")%> - <%=rsOrcs("Descr")%></option>
                                                          <%rsOrcs.movenext%>
                                                      <%loop%>
                                          	</select>
                                       </td>
                                    </tr>
                                    
                                    <%
                                        rsOrcs.Close
                                        Set rsOrcs = Nothing
                                    %>
                                          
                                <% end if %>
                                
                                
                                
                                
                                
                                
                      			  <tr>
                      			       <td colspan="2">
                      			               &nbsp;
                      			       </td>
                      			  </tr>
                      			  
                      			  <tr>
                      			       <td colspan="3" class="p-3 mb-2 bg-warning text-dark">
                      			               
                      			               * Este campo deverá ser preenchido com a <b>unidade que fará o cadastro da contratação no SPO</b>, caso seja a mesma que cadastrou a planilha, pode ser deixado em branco.
                      			       </td>
                      			  </tr>
                      			  
                          </table>
                          
                          
                          
                          <% if (CodOrcamento = "") Then %>
                                <input type="Hidden" name="Tipo" value="I">
                                
                                <%if (modo = "importar") or (modo = "importarproj") then %>
                      						  <input type="hidden" name="modo" value="<%=modo%>">
                      					<%end if%>
                                    
                          			</form>
                  				<% else %>
                  				      <input type="Hidden" name="Tipo" value="A">
                  				      </form>
                  				      
                  				      <%if session("CodUsuario") = CodDono then%>
                        				      <form action="plan_orcamento_sql.asp" name="excluirorcamento">
                                          <input type="Hidden" name="Tipo" value="E">
                              						<input type="Hidden" value="<%=Descricao%>" name="NomePlanilhaExcluida">
                              						<input type="Hidden" name="CodOrcamento" value="<% =CodOrcamento %>">
                              				</form>
                              	<%end if%>
                  				<% end If %>
                          		
                         
                          
                          <% If (CodOrcamento = "") Then %>
                      					
                      					<table width="100%" border="0">
                          
                                		<tr> 
                                			   <td align="center">
                                			        <%if (modo = "importar") or (modo = "importarproj") then %>
                                			           <button type="submit" class="btn btn-success" onclick="javascript:IncluirAlterar(document.forms[0],true);">&nbsp;&nbsp;&nbsp;&nbsp;Incluir&nbsp;&nbsp;&nbsp;&nbsp;</button>
                                			        <%else%>
                                			           <button type="submit" class="btn btn-success" onclick="javascript:IncluirAlterar(document.forms[0],false);">&nbsp;&nbsp;&nbsp;&nbsp;Incluir&nbsp;&nbsp;&nbsp;&nbsp;</button>
                                			        <%end if%>
                                			   </td>
                                		</tr>
                                		
                                </table>
                      					
                  				<% Else %>
                  				
                  				      <table width="60%" height="60px" border="0" align="center">
                          
                                		<tr> 
                                			   <td width="50%" align="center"> 
                              				          <button type="submit" class="btn btn-success" onclick="javascript:IncluirAlterar(document.forms[0],false);">&nbsp;&nbsp;&nbsp;&nbsp;Alterar&nbsp;&nbsp;&nbsp;&nbsp;</button>
                                      	 </td>
                                      					
                                      	 <td width="50%" align="center">		
                                      					<%if session("CodUsuario") = CodDono then%>
                                         						<button type="button" class="btn btn-danger" onclick='$("#modalExemplo").modal("show");'>&nbsp;&nbsp;&nbsp;&nbsp;Excluir&nbsp;&nbsp;&nbsp;&nbsp;</button>
                                        				<%else%>
                                                    <button type="button" class="btn btn-secondary" onclick='$("#modalNaoExcluir").modal("show");'>&nbsp;&nbsp;&nbsp;&nbsp;Excluir&nbsp;&nbsp;&nbsp;&nbsp;</button>
                                                <%end if%>
                                                
                                         </td>    
                                		</tr>
                                		
                                </table>         
                  				
                  				<% End If %>
                  				
                  				
                  				
                  				
            				
            				
                    
        </div>
        
    </div>



<!-- Modal -->
<div class="modal fade" id="modalExemplo" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-sm" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel">Exclusão de planilha</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#modalExemplo").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetalhes">
        Tem certeza que deseja excluir esta planilha?
      </div>
      <div class="modal-footer">
          <button type="button" class="btn btn-danger" onClick="javascript:document.excluirorcamento.submit();">Excluir</button>
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#modalExemplo").modal("hide");'>Cancelar</button>
      </div>
    </div>
  </div>
</div>



<!-- Modal -->
<div class="modal fade" id="modalNaoExcluir" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-sm" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="NaoExcluirLabel">Exclusão de planilha</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#modalNaoExcluir").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetalhes">
          Somente o criador da planilha pode excluí-la.
      </div>
      <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#modalNaoExcluir").modal("hide");'>Fechar</button>
      </div>
    </div>
  </div>
</div>



<!-- Modal -->
<div class="modal fade" id="modalAviso" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="modalAvisoLabel"><%=Acao%> de planilha</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#modalAviso").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetalhes">
            <%=Controle%>
      </div>
      <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#modalAviso").modal("hide");'>Fechar</button>
      </div>
    </div>
  </div>
</div>



<!-- Modal -->
<div class="modal fade" id="modalUsers" tabindex="-1" role="dialog" aria-labelledby="UsersLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="UsersLabelx">Usuários</h5>
        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#modalUsers").modal("hide");'>
          <span aria-hidden="true">X</span>
        </button>
      </div>
      <div class="modal-body" id="divDetalhes">
					
					<div id="accordion" style="width: 100%;height: 400px;overflow-y: scroll;">
					
					      <%
      					  sql = "select un.nome, un.CodUN, u.quant"
                  sql = sql & " from UnidadeNegocio un"
                  sql = sql & " inner join"
                  sql = sql & " (select codun,count(nome) as quant"
                  sql = sql & " from usuario u"
                  sql = sql & " group by codun) u ON un.CodUN=u.CodUN"
                  sql = sql & " where un.codUN <> " & Session("codUN") 
                  sql = sql & " order by un.nome"
  
      					  set rsUsers = conn.Execute(sql) 
                  
                  do while not rsUsers.eof
                %>
          					
          					
          					<div class="card" style="background-color:#ffffc0;">
                      <div class="card-header" id="h<%=rsUsers("nome")%>" style="height: 40px;padding: 1px;">
                          <button class="btn" style="width: 100%;" data-bs-toggle="collapse" data-bs-target="#c<%=rsUsers("nome")%>" aria-expanded="false" aria-controls="c<%=rsUsers("nome")%>" onclick='javascript:Usuarios("<%=rsUsers("codun")%>","c<%=rsUsers("nome")%>");'>
                                <%=rsUsers("nome")%>
                          </button>
                      </div>
                  
                      <div id="c<%=rsUsers("nome")%>" class="collapse" aria-labelledby="h<%=rsUsers("nome")%>" data-bs-parent="#accordion">
                        <div class="card-body">
                        
                        </div>
                      </div>
                    </div>
          					
          					<%rsUsers.movenext%>
      					<%
                  loop
                  rsUsers.close
                %>
            
          </div>
					
          
      </div>
      <div class="modal-footer">
          <button type="button" class="btn btn-success" data-dismiss="modal" onclick='incluirUsuarios(<%=CodOrcamento%>);'>Incluir usuários selecionados</button>
          &nbsp;&nbsp;
          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#modalUsers").modal("hide");'>Fechar</button>
      </div>
    </div>
  </div>
</div>







<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/DataAtual.inc"-->
<!-------------------------------------------------------------------------------------------------->
<!--#include file="include/ConverteValor.inc"-->
<!-------------------------------------------------------------------------------------------------->





</body>
</html>
