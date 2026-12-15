<!--#include file="include/DBConnect.inc"-->

<%
'Por.............: 
'Descrição.......: Cadastro de serviços especiais

%>

<html>
<head>
<title>SPO - Sistema de Preços e Orçamentos</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<style>
  #divBuscaSE {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo*/ 
        left: 50%; 
        top: 60%;
        margin-left: -400px;
        margin-top: -320px;
        z-index: 1000;  /*Faz com que fique sobre todos os elementos da página */
        
  }
</style>

<script src="jquery/jquery.js"></script>


<script language="JavaScript">
<!--#include file="include/EInteiro.js"-->
<!--#include file="include/EstaVazio.js"-->
<!--#include file="include/DuplicaCaracteres.js"-->
<!--#include file="include/substituir.js"-->
<!--#include file="Ajax/ajax.js"-->


//-------------------------------------------------------

function pdivBuscaSE(campo,visivel){  
  var conteudo = document.getElementById("divBuscaSE");
  
  if (visivel){
                                                  
    conteudo.style.display = "block";
    //conteudo.style.left = 300;
    //conteudo.style.top = 250;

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


function ocultaBotao(){  
  var divCadastrar = document.getElementById("divCadastrar");
  
  divCadastrar.style.display = "none";
}

             
function wopen(page)
{
	window.submete = document.pes_servico;
	window.campo = document.pes_servico.codigo;
	var outraJanela =  window.open(page,"grupo","toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no,copyhistory=no");
}

function validaPesquisa()
{
	if(document.pes_servico.TipoServico[0].selected && EstaVazio(document.pes_servico.codigo.value) && EstaVazio(document.pes_servico.nome.value) && EstaVazio(document.pes_servico.filtro.value))
	{
		alert("Você deve fornecer o código, nome, filtro ou tipo do serviço que pretende pesquisar!");
		return false;
	}
  
  if(document.pes_servico.TipoServico[0].selected && EstaVazio(document.pes_servico.codigo.value)){
      if ((document.pes_servico.TipoServico[0].selected && document.pes_servico.nome.value.length < 3) && (document.pes_servico.filtro.value.length < 3))
        {
          alert("A pesquisa está muito curta!");
    		  return false;
        }
  }
	
	if(!EInteiro(document.pes_servico.codigo.value))
	{	
		alert("O valor do campo \"Código\" deve ser um número inteiro!");
		return false;
	}
	
	document.pes_servico.nome.value = DuplicaCaracteres(document.pes_servico.nome.value, "'");
	document.pes_servico.filtro.value = DuplicaCaracteres(document.pes_servico.filtro.value, "'");
	return true;
}


</script>

</head>
<body>

    <%Session("menu") = "SE"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 50%;align:center;height: 90%;margin: auto;border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Cadastro de Serviços Especiais
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
        
        <!---Pesquisa de Serv. Esp.---------------------------------------------->
        <div style="text-align: center">
            <p><b>Verifique se existem serviços que atendam sua necessidade antes de realizar uma nova inclusão.</b></p>
            <p><a href="javascript:pdivBuscaSE(this,true);preencheComboSE(0,'listaG','','');" class="btn btn-primary btn-sm">Pesquisar serviços especiais</a><p>
        </div>
        <!----------------------------------------------------------------------->
        
        <hr>
            
        
            <form method="post" action="cad_SE_SQL.asp" name="pes_servico" onsubmit="ocultaBotao();">
                <table width="100%">
                    <tr height="50px">                                            
                        <td width="25%">Grupo</td>
                        <td width="75%">
                            <%
                      					'Set RSTipoServico = Conn.execute("EXEC lisTipoServico ")       Banco.dbo.PrecoServico
                                        if Session("codUN") = 3668 then 'Liberado só para EPC
                                            Set RSTipoServico = Conn.execute("select CodGrupo, DescrCompleta from Banco.dbo.Servicos_Grupo order by descrCompleta")
                                        else
                                            Set RSTipoServico = Conn.execute("select CodGrupo, DescrCompleta from Banco.dbo.Servicos_Grupo where ativo=1 order by descrCompleta")
                                        end if
                      					
                      					If Not RSTipoServico.EOF Then
                    				%>
                    					<select name="TipoServico" size="1" onchange="location.href='cad_SE.asp?TS='+this.value;">
                    						  <option value="0">Escolha um grupo de serviços
                    				<%	Do While Not RSTipoServico.EOF %>				
                    						    <option value="<% =RSTipoServico("CodGrupo") %>" <%if CStr(Request("TS")) = CStr(RSTipoServico("CodGrupo")) then%>selected<%end if%> ><%=RSTipoServico("DescrCompleta")%>
                    				<%
                    						RSTipoServico.MoveNext()
                    						Loop
                    				%>
                    					</select>
                    				
                    				<%	Else %>
                    				    Não há nenhum tipo de serviço cadastrado!
                    				<%	
                    					 End If
                    					 RSTipoServico.Close()
                    				%>
                        </td>
                    </tr>
                    
                    <%if Request("TS") > 0 then%>
                        <tr height="50px">
                          <td width="25%">Subgrupo</td>
                          <td width="75%">
                                <%
                  					'Set RSSG = Conn.execute("select left(CodServico,4) as cod, CodServico, descricao from Servico where TipoServico = "& Request("TS") &" and CodServico like '%00' and not CodServico like '%0000' and Status=2  order by Descricao")
                                    Set RSSG = Conn.execute("select CodSubGrupo, DescrCompleta from Banco.dbo.Servicos_SubGrupo where CodGrupo="& Request("TS") &" and ativoSPO=1 order by descrCompleta")
                  					
                  					If Not RSSG.EOF Then
                				%>
                					<select name="SGServ" size="1" onchange="location.href='cad_SE.asp?TSG='+this.value+'&TS='+<%=Request("TS")%>;">
                						  <option value="0">Escolha um subgrupo de serviços</option>
                				<%	Do While Not RSSG.EOF %>				
                						    <option value="<% =RSSG("CodSubGrupo") %>" <%if CStr(Request("TSG")) = CStr(RSSG("CodSubGrupo")) then%>selected<%end if%> title="<% =RSSG("DescrCompleta") %>"><% =LEFT(RSSG("DescrCompleta"),53) %> </option>
                				<%
                						RSSG.MoveNext()
                						Loop
                				%>
                					</select>
                				
                				<%	Else %>
                				    Não há nenhum subgrupo de serviço cadastrado para este grupo!
                				<%	
                					 End If
                					 RSSG.Close()
                				%>
                          </td>
                        </tr>
                    <%end if%>
                    
                    
                    <%if Request("TSG") > 0 then%>
                        
                        <input type="hidden" name="TS" value="<%=Request("TS")%>">
                        <input type="hidden" name="TSG" value="<%=Request("TSG")%>">
                    
                        <%
                            SQL = "select codunidademedida, nome, UPPER(descricao) as descricao from banco.dbo.unidademedida where exibir=1 order by nome"
                            Set RS_Unid = CONN.Execute(SQL)
                        %>
                    
                          <tr height="50px">
                              <td>Descrição Curta</td>
                              <td><input type="text" class="form-control" name="descrCurta" maxlength="40" required placeholder="Máximo 40 caracteres"></td>
                          </tr>
                          
                          <tr height="50px">
                              <td>Descrição Longa</td>
                              <td><input type="text" class="form-control" name="descrLonga" maxlength="255" required placeholder="Máximo 255 caracteres"></td>
                          </tr>
                          
                          <tr>
                              <td>Unid. Med.</td>
                              <td>
                                    <select name="unimed" style="width:300px;" required>
                                        <option value="">Unid. Med.</option>
                                        <%While Not RS_Unid.eof%>
                                            <option value="<%=RS_Unid("codunidademedida")%>"><%=RS_Unid("Nome")%> - <%=RS_Unid("Descricao")%></option>
                                        <%  
                                      	RS_Unid.MoveNext
                                      	Wend
                                      	%>
                                    </select>
                              </td>  
                                
                          </tr>
                          
                    <%end if%>
                    
                </table>
                
                    <br>
                
                    <%if Request("TSG") > 0 then%>
                        <div id="divCadastrar" align="center">  
                              <td align="right" colspan="2"><button type="submit" class="btn btn-success">Cadastrar</button></td>
                        </div>
                    <%end if%>
            </form>
            
            
            <br>
            
            <%if request("cad") = "OK" then

                    SQL = "select top 1 CONCAT(Tipo_BE,FORMAT(codservico, '00000000')) as codservico, descrCompleta, descrSiiS from banco.dbo.Servicos where CodCriadorSPO="& session("codusuario") &" order by CodServico desc"
                    Set RS_SE = CONN.Execute(SQL)

            elseif request("cad") <> "" then
            
                    SQL = "select CONCAT(Tipo_BE,FORMAT(codservico, '00000000')) as codservico, descrCompleta, descrSiiS from banco.dbo.Servicos where CodServico=" & request("cad")
                    Set RS_SE = CONN.Execute(SQL) 
                    
            end if%>
            
            <% if request("cad") <> "" then %>
            
                <table class="table table-sm table-bordered" style="BORDER: #000000 1px solid;">
                    <% if request("cad") <> "OK" then %>
                        <tr style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;background-color:#f00;color:#fff;"> 
                            <td colspan="2"><b>Já existe um serviço com esta configuração.</b></td>
                        </tr>
                    <% end if %>
                    <tr style="border-right: #000000 1px solid;border-bottom: #000000 1px solid;"> 
                        <td width="15%"><b>N. Preço</b></td>
                        <td width="85%"><%=RS_SE("codservico")%></td>
                    </tr>
                    <tr>
                        <td width="15%"><b>Descr. Curta</b></td>
                        <td width="85%"><%=RS_SE("descrSiiS")%></td>
                    </tr>
                    <tr>
                        <td width="15%"><b>Descr. Longa</b></td>
                        <td width="85%"><%=RS_SE("descrCompleta")%></td>
                    </tr>
                </table>
                
            <% end if %>
            
            
        
        </div>
        
    </div>
    
    <div id="divBuscaSE" style="background-color: #FFFFFF;width: 800px;height: 345px;position: absolute;border-style:solid;border-width:4px;border-color:#000;-webkit-border-radius:10px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: left;">
                              
    </div>
    
    <script>
        pdivBuscaSE(null,false);
    </script>
    
</body>
</html>
<%	Conn.close	%>