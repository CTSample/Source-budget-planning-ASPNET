<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/ASPTimeOut.inc" -->
<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: 
  '	Data......: 19/04/1999
  '	Atualizado: 17/09/2012
  '	Por.......: Julio Cesar
  '	Descrição.: Pesquisa de orçamento
  ' Alterações: Novo desenho - Inclui todas as ferramentas referentes as planilhas na mesma tela.
  '------------------------------------------------------------------------------------------------
  
  Response.addHeader "pragma", "no-cache"
  Response.CacheControl = "Private"
  Response.ExpiresAbsolute = #1/5/2000 12:12:12#
  
  'Server.ScriptTimeout=3050000000
  'conn.CommandTimeout=3050000000
  
  if session("codgrupousuario") < 2 then
        Response.Redirect("acesso_negado.asp")
        response.end
  end if

 Session("Filtro") = "" 

 Session("VoltarPlan") = Request.ServerVariables("URL") & "?" & Request.Querystring
 


Descricao = Request("Descricao") 
CodTipoOrcamento = Request("CodTipoOrcamento") 
CodUn=session("CodUn")
CodUsuario=session("CodUsuario")
comlicitacao=Request("comlicitacao") 

%>

<html>
<head>
<title>Planilha de orçamento</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>

<style>
  td#Centro {text-align:center};
  a:link    {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#0000FF";font-size:11px;text-decoration:underline};
  a:active  {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#0000FF";font-size:11px;text-decoration:underline};
  a:visited {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#0000FF";font-size:11px;text-decoration:underline};
  a:hover   {font-family:Verdana, Arial, Helvetica, sans-serif; color:"#000099";font-size:11px;text-decoration:underline};
  
  
  #div1 {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo*/ 
        left: 50%; 
        top: 60%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000;  /*Faz com que fique sobre todos os elementos da página */
        
  }
</style>

<script LANGUAGE="javascript">
//---------------------------------------------------------------------------------------------------
<!--#include file="include/EstaVazio.js"-->
//---------------------------------------------------------------------------------------------------

//Não permite usar o "voltar" do browser
window.history.forward(1);

//---------------------------------------------------------------------------------------------------

jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
});

//---------------------------------------------------------------------------------------------------

function ValidaPesquisa(form)
{
	//if ( (! EstaVazio(form.Descricao.value)) || (form.CodTipoOrcamento.options[form.CodTipoOrcamento.selectedIndex].value != "") || (form.CodArea.options[form.CodArea.selectedIndex].value != "") )
	if ( (! EstaVazio(form.Descricao.value)) || (form.CodTipoOrcamento.options[form.CodTipoOrcamento.selectedIndex].value != "") )
		return true;
	else
	{
		alert("Preencha algum campo para pesquisa");
		return false;
	}
}

//---------------------------------------------------------------------------------------------------

function wopenANTIGO(codorc,opc)
{
  var destino = "";
  
  //alert(codorc+" - "+opc+" - "+descr);
  
  switch (eval(opc)){
    case 1 :
             destino = "plan_planilha3.asp?codorcamento="+ codorc +"&filtro=000000&combofiltro=true";
             break;
    case 2 :
             destino = "plan_planilha1.asp?CodOrcamento="+ codorc;
             break;
    case 3 :
             destino = "orc_resumoservicos_lis.asp?CodOrcamento="+ codorc;
             break;
    case 4 :
             destino = "orc_servicoespecial_alt.asp?CodOrcamento="+ codorc;
             break;
    case 5 :
             destino = "orc_cons.asp?CodOrcamento="+ codorc;
             break;
    case 6 :
             destino = "orc_atualiza_alt.asp?CodOrcamento="+ codorc;
             break;
    case 7 :
             destino = "orc_copiarorc.asp?CodOrcamento="+ codorc;
             break;
    case 8 :
             destino = "orc_transfplan.asp?CodOrcamento="+ codorc;
             break;
    case 9 :
             destino = "orc_exportaplan.asp?CodOrcamento="+ codorc;
             break;
  }
  
  //alert(destino);
  window.location = destino;
  
}


//---------------------------------------------------------------------------------------------------



function wopen(codorc,opc,i0)
{
  var destino = "";
  var url_do_post = "";
  
  
  switch (eval(opc)){
    case 1 :
             url_do_post = "plan_planilha3.asp?filtro=000000&tipo=F&comtotais=false";
             //data = "codorcamento="+ codorc +"&filtro=000000&combofiltro=true";  
             break;
    case 2 :
             url_do_post = "plan_planilha1.asp";
             break;
    case 3 :
             url_do_post = "orc_resumoservicos_lis.asp";
             break;
    case 4 :
             url_do_post = "orc_servicoespecial_alt.asp";
             break;
    case 5 :
             url_do_post = "orc_cons.asp";
             break;
    case 6 :
             url_do_post = "orc_atualiza_alt.asp";
             break;
    case 7 :
             url_do_post = "orc_copiarorc.asp";
             break;
    case 8 :
             url_do_post = "orc_transfplan.asp";
             break;
    case 9 :
             url_do_post = "orc_exportaplan.asp";
             break;
    case 10 :
             url_do_post = "sysorc_relatorio_12_1.asp";
             break;
    case 11 :
             url_do_post = "orc_geraZIP.asp";
             break;
    
  }
  
   
  //alert(codorc+" - "+opc);
  
  if ((opc != 3) && (opc != 5) && (opc != 10)){
      document.getElementById("abredestino").action = url_do_post;
      document.getElementById("CodOrcamento").value = codorc;
      document.getElementById("i0").value = i0;
      document.getElementById("abredestino").submit();
  }else if (opc == 5){
      window.open(url_do_post+"?CodOrcamento="+codorc,"depura","toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=yes,copyhistory=no");
  }else{
      window.open(url_do_post+"?CodOrcamento="+codorc);
  }
  
  
  
  
  //alert(destino);
  //window.location = destino;
  
}

               
//---------------------------------------------------------------------------------------------------

function PosicionarDiv(visivel){  
  $("#modalAguarde").modal("show");
  
  var conteudo = document.getElementById("div1");
  if (visivel){
    conteudo.style.display = "block";
  }
  else{
    conteudo.style.display = "none";
  }
}

</script>


<% 
  Controle = Request("Controle")
  
  If Controle <> "" Then 
    	 If Controle = "E" Then 
    		    Controle = "Planilha de orçamento excluída com sucesso!"
    	 End If 
  End If 
 %>



</head>

<body <% If Controle <> "" Then %> onload='$("#modalAviso").modal("show");' <%end if%> >

    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
    <form action="" method="post" id="abredestino">
        <input type="Hidden" id="CodOrcamento" name="CodOrcamento" value="">
        <input type="Hidden" id="i0" name="i0" value="">
    </form>
    
    
    <%On Error Resume Next%>
    
    
    <div style="position: fixed; right: 20px; top: 100px; background-color:#fff;width: 195px;align:center;height: 195px;margin: auto;border-radius:20px;box-shadow: 5px 5px 5px #999;">
        <div class="dropdown dropstart" align="center" style="font-size:13px;">
            <table style="font-size:13px;">
                <tr style="height: 37px;" align="center">
                    <td width="30%" colspan="2"><b>LEGENDA</b></td>
                </tr>
                <tr style="height: 37px;" align="center">
                    <td width="30%"><img src="img/SemLicita.png" style="width: 35px"></td>
                    <td width="70%">SEM Contratação</td>
                </tr>
                <tr style="height: 37px;" align="center">
                    <td width="30%"><img src="img/ComLicita.png" style="width: 34px"></td>
                    <td width="70%">COM Contratação / Somente leitura</td>
                </tr>
                <tr style="height: 37px;" align="center">
                    <td width="30%"><span class="badge badge-dark" style="background-color: #11f;">00000</span></td>
                    <td width="70%">Nº Contratação</td>
                </tr>
                <tr style="height: 37px;" align="center">
                    <td width="30%"><span class="badge badge-dark" style="background-color: #1a1;">00000</span></td>
                    <td width="70%">Nº RC SIIS</td>
                </tr>
            </table>
            
        </div>   
        <br>
    </div>
  

    <div style="background-color:#fff;width: 70%;align:center;height: 90%;margin: auto;border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            <table width="90%" align="center">
                <tr>
                    <td width="60%" align="left" style="font-size:20px; color: #fff;">
                        Planilha para Orçamento
                    </td>
                    
                    <td width="20%" align="right">
                        <a href="plan_planilha1.asp" class="btn btn-outline-light btn-sm">Nova Planilha</a>
                    </td>
                    
                    <td width="20%" align="right">
                        <!------- HANA ----  
                        <a href="plan_planilha1.asp?modo=importarproj" class="btn btn-outline-light btn-sm">Importação: Projetista</a>
                        -------------->
                    </td>
                    
                </tr>
            </table>
        </div>
        
        
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
              
              <form action="orc_principal.asp" method="post" name="pesquisaorcamento" onSubmit="return ValidaPesquisa(this);" style="margin: 0;">
                        
                    		<table width="100%" border="0">
                    		      <tr style="background-color:#396da0; color: #fff;height: 35px;"> 
                              			<td align="center">
                              			     Pesquisa de planilhas
                              			</td>
                              </tr>
                          		<tr> 
                              			<td> 
                                  				<table width="100%" border="0">
                                  				    <tr height="50px">
                                  				        <td width="15%">
                                  				            <b>Objeto:</b>
                                  				        </td>
                                  				        <td width="100%">
                                  				            <div class="form-group">
                                                          <input type="text" class="form-control" name="Descricao" placeholder="Digite uma parte do objeto">
                                                      </div>
                                  				        </td>
                                  				    </tr>
                                  				    
                                  				    <tr height="50px">
                                        					<td width="15%">
                                        							<b>Orçamento de:</b>
                                        					</td>
                                        					<td width="85%">
                                          						<font face="Arial, Helvetica, sans-serif" size="2" color="#000000"> 
                                            						<% SQL = "EXECUTE lisTipoOrcamento"
                                            						   Set RS = CONN.Execute(SQL)
                                            						   If not RS.EOF Then %> 
                                            						   
                                                  						<select name="CodTipoOrcamento" style="height: 25px">
                                                  							 <option value="0">TODOS</option>
                                                  							 <% Do While not RS.Eof %>
                                                  								    <option value="<% =RS("CodTipoOrcamento") %>" <%if CInt(RS("CodTipoOrcamento")) = CInt(CodTipoOrcamento) then response.Write(" selected") end if%>>
                                                  									   <% =left(RS("Nome"),30) %>
                                                  								    </option>
                                                  								    <% RS.MoveNext %>
                                                  							 <% Loop %>
                                                  						</select>
                                                  						
                                            						<% Else %>
                                            							     Nenhum registro foi encontrado.
                                            						<% End If %>
                                          						</font>
                                                      
                                                      &nbsp; <b>Listar:</b>
                                                             
                                                      <select name="limitePlan" style="height: 25px">
                                                          <option value="5" <%if ((CInt(Request("limitePlan")) = 5) or (CInt(Request("limitePlan")) = 0)) then response.write(" selected") end if%>>5</option>
                                                          <option value="10" <%if CInt(Request("limitePlan")) = 10 then response.write(" selected") end if%>>10</option>
                                                          <option value="20" <%if CInt(Request("limitePlan")) = 20 then response.write(" selected") end if%>>20</option>
                                                          <option value="30" <%if CInt(Request("limitePlan")) = 30 then response.write(" selected") end if%>>30</option>
                                                          <option value="600" <%if CInt(Request("limitePlan")) = 600 then response.write(" selected") end if%>>Todos</option>
                                                      </select>
                                                      
                                                      &nbsp; <b>Visibilidade:</b>
                                                             
                                                      <select name="visibPlan" style="height: 25px">
                                                          <option value="visivel" <%if Request("visibPlan") = "visivel" then response.write(" selected") end if%>>Visíveis</option>
                                                          <option value="oculta" <%if Request("visibPlan") = "oculta" then response.write(" selected") end if%>>Ocultas</option>
                                                      </select>
                                                      
                                                      
                                                      &nbsp;
                                                          <input class="form-check-input" type="checkbox" name="comlicitacao" id="comlicitacao">
                                                          <label class="form-check-label" for="comlicitacao">
                                                            <b>Contratações:</b>
                                                          </label>
                                                      
                                                      
                                                      &nbsp;&nbsp;<button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                                                      
                                        					</td>
                                      				</tr>
                                      			</table>
                                    </td>
                              </tr>
                        </table>
              </form>
               
               
               
              
               
               
               
              <div style="width: 100%;height: 410px;overflow-y: scroll;" align="center"> 
               
                       <% If ( (Descricao <> "") or (CodTipoOrcamento <> "") or (comlicitacao <> "") ) Then 
                                SQL = "SELECT distinct lic.Numero, lic.reqme, lic.rc_siis, orc.*, ISNULL(ou.edicao, 1) as edicao, ISNULL(ofv.codorcamento, 0) as favorita"
                        				SQL = SQL & " FROM Orcamento orc" 
                        				SQL = SQL & " LEFT JOIN SysOrcLicitacao lic ON orc.CodOrcamento = lic.CodOrcamento"
                        				SQL = SQL & " LEFT JOIN Orcamento_Usuarios ou ON orc.CodOrcamento = ou.CodOrcamento and ou.codusuario=" & CodUsuario
                        				SQL = SQL & " LEFT JOIN Orcamento_Favorito ofv ON orc.CodOrcamento = ofv.CodOrcamento and ofv.codusuario=" & CodUsuario
                        				SQL = SQL & " WHERE SPOHana = 1 and"
                        				SQL = SQL & "  (orc.CodUN="& CodUn &" or orc.codadmin="& CodUn &" or ou.codusuario="& CodUsuario &") and"
                        				SQL = SQL & "  orc.Descricao LIKE  '%" & Descricao & "%'"
                        				 
                               If CodTipoOrcamento <> "0" Then 
                              	 SQL = SQL & "  and orc.CodTipoOrcamento =  " & CodTipoOrcamento
                               End If
                               
                               If comlicitacao <> "" Then 
                              	 SQL = SQL & " and not orc.CodLicitacao is null"
                               End If
                               
                               If Request("visibPlan") = "oculta" Then 
                              	  SQL = SQL & " and orc.oculto = 1"
                               Else
                                  SQL = SQL & " and orc.oculto = 0"
                               End If
                               
                               SQL = SQL & " order by favorita DESC, orc.codorcamento DESC"
                               
                               
                               
                               Set RS = CONN.Execute(SQL) 
                       %>
                      
                                                 <table border="0" bordercolor="#000099" align="center" width="100%" class="table table-sm table-bordered table-hover">
                                                      <thead>
                                                          <tr align="center" valign="middle" bgcolor="#000099" style="color: #fff;font-size:13px;"> 
                                                              <td width="7%">
                                                                    <b>Favoritas</b>
                                                              </td>
                                                              
                                                              <td width="10%" align="center"> 
                                                                    <b>ID / <img src="img/Interrog.png" width="15px"  class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Exibe o ID da planilha e o Nº da Contratação, quando cadastrada"><br>Nº Contratação</b>
                                                              </td>
                                                              
                                                              <td width="71%" align="center"> 
                                                                    <b>Objeto</b>
                                                              </td>
                                                              
                                                              <td width="12%">
                                                                    <b>Opções</b>
                                                              </td>
                                                          </tr>
                                                      </thead>
                                      
                                      
                                                			<% If not RS.Eof Then 
                                                                   limite = CInt(Request("limitePlan"))
                                                                   i = 1
                                                                   
                                                                   Do While (not RS.Eof) and ((i <= limite) or (limite=999999))
                                                                   
                                                                     Edicao = False

                                                                     if ISNULL(RS("codlicitacao")) then
                                                                        if RS("CodUN") = CodUn or RS("codadmin") = CodUn then
                                                                            Edicao = True
                                                                        else
                                                                            if RS("edicao") = true then
                                                                                Edicao = True
                                                                            end if
                                                                        end if
                                                                     end if
                                                                      
                                                                   
                                                                        i = i + 1
                                                                   %>
                                                                
                                                                
                                                                
                                                                                  <tr style="font-size:12px" > 
                                                                                        <td align="center" valign="middle">
                                                                                            <%if RS("favorita") > 0 then%>
                                                                                                <img src="img/estrela.png" style="width: 25px;cursor: hand;" class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Marque para que esta planilha apareça entre as primeiras da lista" onclick='$.post( "orc_principal_favoritas.asp", { codorcamento: <%=RS("CodOrcamento")%>, opc: "desmarcar" } );setTimeout(function(){ location.reload(); }, 500);'>
                                                                                            <%else%>
                                                                                                <img src="img/estrelatransp.png" style="width: 25px;cursor: hand;" class="img-fluid"  data-toggle="tooltip" data-bs-placement="bottom" title="Marque para que esta planilha apareça entre as primeiras da lista" onclick='$.post( "orc_principal_favoritas.asp", { codorcamento: <%=RS("CodOrcamento")%>, opc: "marcar" } );setTimeout(function(){ location.reload(); }, 500);'>
                                                                                            <%end if%>
                                                                                            
                                                                                        </td>
                                                                                        
                                                                            						<td align="center" valign="middle" <% if ISNull(RS("codlicitacao")) then%>style="cursor: hand;" onclick="javascript: wopen(<% =RS("CodOrcamento") %>,1,1);" <%end if%>>
                                                                            							   <%=RS("codorcamento")%>
                                                                            							  
                                                                                                         <!------------
                                                                          							     <%'' if not ISNull(RS("codlicitacao")) then%>
                                                                          							         <br>
                                                                              							     <span class="badge badge-dark" style="background-color: #11f;">
                                                                                                                <%'=RS("Numero")%>
                                                                                                             </span>
                                                                                                         <%'end if%> 
                                                                                                         --------------->
                                                                                                         
                                                                                                         <% if not ISNull(RS("codlicitacao")) then%>
                                                                          							         <br>
                                                                              							     <span class="badge badge-dark" style="background-color: #11f;">
                                                                                                                <%=RS("ReqME")%>
                                                                                                             </span>
                                                                                                         <%end if%>
                                                                                                        
                                                                                                        <!------------
                                                                                                         <% 'if not ISNull(RS("rc_siis")) then%>
                                                                                      							         <br>
                                                                                      							         
                                                                                          					 <span class="badge badge-dark" style="background-color: #1a1;">
                                                                                                                <%'=RS("rc_siis")%>
                                                                                                             </span>
                                                                                                             
                                                                                                         <%'end if%> 
                                                                                                         --------------->
                                                                                            
                                                                                              
                                                                            						</td>
                                                                            						<td valign="middle" <% if ISNull(RS("codlicitacao")) then%>style="cursor: hand;" onclick="javascript: wopen(<% =RS("CodOrcamento") %>,1,1);" <%end if%>> 
                                                                            						    <% =left(RS.Fields("Descricao"),255) %>
                                                                        							  </td> 
                                                                        							  <td valign="middle" align="center" >
                                                                        							       
                                                                        							             
                                                                                                  
                                                                                                  
                                                                                                  <div class="dropdown dropstart">
                                                                                                    <button <% if Edicao then%>class="btn btn-primary<%else%>class="btn btn-secondary<%end if%> dropdown-toggle" style="height: 30px; width: 50px !important;font-size:15px;" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
                                                                                                    </button>
                                                                                                    <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton" style="background-color: #FFFFE0;">
                                                                                                          <% if Edicao then%>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,1,1);">Abrir</a></li>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,2,1);">Dados Básicos</a></li>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,4,1);">Serviços Especiais</a></li>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,5,1);">Depuração</a></li>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,6,1);">Atualização (i0)</a></li>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,8,1);">Transf./Copiar</a></li>
                                                                                                          <%end if%>
                                                                                                              
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,3,1);">Visualização</a></li>
                                                                                                              
                                                                                                              <%'if Session("codgrupousuario") = 10 then%>
                                                                                                                  <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: window.open('sysorc_relatorio_PlanilhaREF.asp?tipo=CP&codorcamento=<% =RS("CodOrcamento") %>','_blank','');">Visualização PDF</a></li>
                                                                                                              <%'end if%>
                                                                                                              
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,7,1);">Copiar</a></li>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,9,1);">Exportar (excel)</a></li>
                                                                                                              <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,10,1);">Lista Ofertados</a></li>
                                                                                                              
                                                                                                              <%
                                                                                                              sql_i0 = "select CodFrente from FrenteServico where CodOrcamento="& rs("codorcamento") &" and not CodServico IN (select CodServicoEspecial from ServicoEspecial where CodOrcamento="& rs("codorcamento") &")"
                                                                                                              set rs_i0=conn.execute(sql_i0)
                                                                                                              
                                                                                                              if not rs_i0.eof then
                                                                                                                 %> 
                                                                                                                    <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="javascript: wopen(<% =RS("CodOrcamento") %>,11,<%=RS("DataI0")%>);">Regulamentações</a></li>
                                                                                                                 <% 
                                                                                                              end if
                                                                                                              
                                                                                                              rs_i0.Close()
                                                                                                              
                                                                                                                                                                                                                              
                                                                                                              if inStr(Session("Acessos"),"TESTECPI") > 0 then %>
                                                                                                              
                                                                                                                    <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href="TESTE_CPI.asp?Codorc=<% =RS("CodOrcamento") %>">Teste JSON</a></li>
                                                                                                              
                                                                                                              <%end if%>
                                                                                                              
                                                                                                              
                                                                                                              <div class="dropdown-divider"></div>
                                                                                                              <%if Request("visibPlan") = "visivel" then%>
                                                                                                                  <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href='javascript:$.post("plan_orcamento_sql.asp", { CodOrcamento: "<% =RS("CodOrcamento") %>", Tipo: "O" });setTimeout(function(){ location.reload(); }, 500);'>Ocultar</a></li>
                                                                                                              <%else%>
                                                                                                                  <li style="height: 23px !important;font-size:13px;"><a class="dropdown-item" href='javascript:$.post("plan_orcamento_sql.asp", { CodOrcamento: "<% =RS("CodOrcamento") %>", Tipo: "R" });setTimeout(function(){ location.reload(); }, 500);'>Reexibir</a></li>
                                                                                                              <%end if%>
                                                                                                    </ul>
                                                                                                 </div>
                                                                                                  
                                                                                            
                                                                        							  </td>
                                                                    					     </tr>
                                                              							
                                                					                 <% RS.MoveNext %>
                                                					
                                                				           <% Loop %>
                                               
                                               
                                      			          <% Else %>
                                                          				<tr>
                                                            					<td colspan="3">
                                                            						  Nenhuma planilha de orçamento foi encontrada
                                                            					</td>
                                                          				</tr>
                                      			         <% End If %>
                                      			
                                                 </table>
                      
                      <% End If %>
              
              </div>
              
        </div>
        
        
        
    </div>
    
    
    <%
    If Err.Number <> 0 Then
      
       Response.Write ("Erro ") &Err.Number&"." &Err.Description&"."
          
    End if
    %>
    



<% RS.Close %>
<% CONN.Close %>


<!-- Modal -->
<div class="modal fade" id="modalAviso" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="modalAvisoLabel">Exclusão de planilha</h5>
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
<div class="modal fade" id="modalAguarde" tabindex="-1" role="dialog" aria-labelledby="ModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-body">
            Aguarde...
      </div>
    </div>
  </div>
</div>


<div id="div1" style="align:center;border-style:solid;border-width:thin;border-color:#555555">
    <table border="0" cellpadding="0" cellspacing="0" width="250px" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
        <tr>
            <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
            <td>&nbsp;<i>Aguarde...</i></td>
        </tr>
    </table>                            
</div>

<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>



</body>
</html>



