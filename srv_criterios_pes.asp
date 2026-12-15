<!--#include file="include/DBConnect.inc"-->

<%
'Por.............: 
'Descrição.......: Interface com o usuário para obter os critérios de pesquisa para Serviço,
'que podem ser codigo, nome, filtro (parte da descricao) ou tipo do serviço.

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

<script src="jquery/jquery.js"></script>


<script language="JavaScript">
<!--#include file="include/EInteiro.js"-->
<!--#include file="include/EstaVazio.js"-->
<!--#include file="include/DuplicaCaracteres.js"-->
<!--#include file="include/substituir.js"-->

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

    <%Session("menu") = "Serv"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 50%;align:center;height: 90%;margin: auto;border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Pesquisa de Serviços
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
            <form method="post" action="srv_resultado_lis.asp" name="pes_servico" onsubmit="return validaPesquisa();">
                <table width="100%">
                    <tr height="50px">
                        <td width="25%">Grupo</td>
                        <td width="75%">
                            <%
                      					'Set RSTipoServico = Conn.execute("EXEC lisTipoServico ")       Banco.dbo.PrecoServico
                                        Set RSTipoServico = Conn.execute("select CodGrupo, DescrCompleta from Banco.dbo.Servicos_Grupo where ativo=1 order by descrCompleta")
                      					
                      					If Not RSTipoServico.EOF Then
                    				%>
                    					<select name="TipoServico" size="1" onchange="location.href='srv_criterios_pes.asp?TS='+this.value;">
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
                					<select name="SGServ" size="1">
                						  <option value="0">Escolha um subgrupo de serviços</option>
                				<%	Do While Not RSSG.EOF %>				
                						    <option value="<% =RSSG("CodSubGrupo") %>" title="<% =RSSG("DescrCompleta") %>"><% =LEFT(RSSG("DescrCompleta"),53) %> </option>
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
                    
                    <tr height="50px">
                        <td>Código (SiiS):</td>
                        <td><input type="text" class="form-control" name="codigo" placeholder="Digite o código do serviço, ou parte dele"></td>
                    </tr>
                    
                    <tr height="50px">
                        <td>Descrição do Serviço</td>
                        <td><input type="text" class="form-control" name="nome" placeholder="Digite uma parte da descrição do serviço"></td>
                    </tr>
                    
                    <tr height="50px">
                        <td>Filtro</td>
                        <td><input type="text" class="form-control" name="filtro" placeholder="Digite outra parte da descrição do serviço"></td>
                    </tr>
                    
                    <tr height="50px">
                        <td>I0</td>
                        <td>
                            <%Set RSi0 = Conn.execute("select anomes, (right(anomes,2)+'/'+left(anomes,4)) as mesano from banco.dbo.fechamentomes where status='F' order by anomes desc")%>
                  					<select name="i0" size="1" style="font-size : 13pt" width="100px">
                  					   
                                <%	Do While Not RSi0.EOF %>	
                  					
                  						      <option value="<% =RSi0("anomes") %>"><% =RSi0("mesano") %></option>
                  						  
                      					<%
                      						RSi0.MoveNext
                      						Loop
                      					%>
                  					</select>
                        </td>
                    </tr>
                    
                    <tr>
                        <td align="right" colspan="2"><button type="submit" class="btn btn-success">Pesquisar</button></td>
                    </tr>
                    
                </table>
                
            </form>
            
            <hr>
            
            
            <!--------
            <p><a href="bancos.asp" target="main">Download dos Relatórios dos Bancos (PDF)</a></p>
            ------------->

            <p><a href="download/diversos/Etrpcm.pdf" class="titulos" target="_blank">Especificações Técnicas, Regulamentação de Preços e Critérios de Medição (Livrão Azul)</a></p>
            
            <!--------
            <p><a href="http://sabesp-info18.sabesp.com.br/licita/Publica.nsf/3.1?OpenForm&A5393B8B5602A749832581520074CC08" class="titulos" target="_blank">Especificações Técnicas, Regulamentação de Preços e Critérios de Medição (Livrão Azul)</a></p>
            ------------->
            
            <p><a href="download/Diversos/SPO_DePara.pdf" target="_blank">De - Para dos números de preços</a></p>
        
        </div>
        
    </div>
    
</body>
</html>
<%	Conn.close	%>