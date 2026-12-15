<html>
<head>

<title></title>

<link rel="shortcut icon" href="img/icone.ico" type="image/x-icon">

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

<%
  Session("codUsuario") = ""
	Session("codUN") = ""
	Session("UnidadeNegocio") = ""
  Session("codgrupousuario") = 0
%>

<script language="JavaScript">

if(navigator.appName == 'Microsoft Internet Explorer')
{
window.location.replace("BrowserNaoPermitido.asp");
}

function login()
{
	if (document.loginUsuario.matricula.value == "")
		{alert("Informe a matrícula do usuário"); return false;}
	if (document.loginUsuario.senha.value == "")
		{alert("Informe a senha do usuário"); return false;}
		
	return true;
}
</script>

</head>
<meta http-equiv="pragma" content="no-cache">

<body onLoad="document.loginUsuario.matricula.focus();">

    <%Session("menu") = "Inicio"%>
    <!--#include file="_menu.asp"-->
    
    <%if request("res") = "s" then%>
        <script>alert("A senha foi enviada ao e-mail cadastrado!")</script>
    <%end if%>
    
    <%if request("res") = "n" then%>
        <script>alert("A matrícula informada não foi encontrada!")</script>
    <%end if%>
    
    
    <div style="background-color:#fff;width: 95%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            SPO - Sistema de Preços e Orçamentos
        </div>
        
        <div style="background-color:#396da0;width: 100%;padding: 2px;align:center;height: 90%;margin: auto;">
            <table width="100%" height="100%">
                <tr>
                    <td width="30%" align="center" bgcolor="#396da0">
                        
                        <table border="0" height="100%" cellpadding="0" cellspacing="0" width="100%">
                              <tr height="5%" style="font-size:16px; color: #fff;"><td align="center">AVISOS</td></tr>
                              <tr style="vertical-align: top;" height="95%"><td>
                                      <div id="divAvisoConteudo" style="width: 100%; height: 100%; overflow-y: scroll;"> 
                                          <table border="0" cellpadding="5" cellspacing="0" width="100%" bgcolor="#FFFFF1" style="font-size:12px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#3E2700">
                                             
                                              <tr><td style="line-height:25px;"><b>04/01/2021</b> - O TEV atualizou seus Procedimentos Operacionais, sendo disponibilizados no SOE:<br>
                                              <a href="http://soe.sabesp.com.br">http://soe.sabesp.com.br</a><br><br>
                                              <b>Procedimentos Operacionais do TEV:</b><br>
                                              - PO-EM0011 - MANUTENÇÃO E ATUALIZAÇÃO DOS BANCOS DE PREÇOS;<br>
                                              - PO-EM0012 - PREÇOS EXTRACONTRATUAIS DE INVESTIMENTO;<br>
                                              - PO-EM0013 - PREÇOS ESPECIAIS PARA SERVIÇOS GERAIS;<br>
                                              - PO-EM0037 - PREÇOS ESPECIAIS PARA SERVIÇOS DE ENGENHARIA.<br>
                                              
                                              <br>
                                              
                                              <b>FAQ</b><br>
                                              Esclarecimentos sobre as dúvidas e sugestões apontadas nas Pesquisas de Satisfação
                                              realizadas pelo Departamento de Valoração para Empreendimentos - TEV: <a href="download/diversos/FAQ-r07.pdf">FAQ</a><br><br>
                                              
                                              <b>13/03/2020</b> - Informamos que os preços do Banco de Serviços Gerais não serão mais 
                                              disponibilizados. Os mesmos deverão ser solicitados através do e-mail do TEV
                                              (bancodeprecos@sabesp.com.br). Informamos ainda que cada unidade solicitante deverá
                                              cadastrar os respectivos códigos de preços de serviços, com base na codificação correspondente
                                              de cada área, não utilizando mais os códigos iniciados em "6".
                                              
                                              <div align="center">
                                              
                                                    <table width="80%" border="1" style="font-size:12px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#3E2700">
                                                        <tr>
                                                            <td align="center"><b>DIRETORIA</b></td>
                                                            <td><b>GRUPO DE PREÇOS</b></td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">M</td>
                                                            <td>32, 33, 34, 35 e 36</td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">R</td>
                                                            <td>50, 51, 52, 53 e 54</td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">P</td>
                                                            <td>37</td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">F</td>
                                                            <td>38</td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">C</td>
                                                            <td>39</td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">T</td>
                                                            <td>40 e 41</td>
                                                        </tr>
                                                    </table>
                                              
                                              </div>
                                              
                                              <br>
                                               
                                              <b>28/03/2018</b> - Informamos que os serviços de Vigilância e Limpeza, do Banco
                                              de Serviços Gerais, não serão mais disponibilizados à partir do p0 Jan/2018. Os
                                              mesmos deverão ser solicitados através do e-mail do TEV (bancodeprecos@sabesp.com.br).
                                              
                                              <br><br>
                                              
                                              <b>23/02/2018</b> - Informamos que o Banco de Preços de Obras e Serviços de Engenharia está 
                                              sendo revisado, e por esse motivo os valores de alguns serviços podem apresentar
                                              variações significativas.
                                              
                                              <br><br>
                                              
                                              <b>25/10/2017</b> - Os serviços de Prestação de Serviços de Transporte de Funcionários em ônibus -
                                              Fretamento Contínuo (P0 = 05/2017) foram atualizados devido as alterações nos valores 
                                              calculados pela SECRETARIA DA FAZENDA.
                                              
                                              <br><br>
                                              
                                              <b>10/04/2017</b> - Conforme informado, planilhas elaboradas no SPO e no Módulo Projetista em suas 
                                              versões anteriores ao SiiS, não serão importadas para esta versão.
                                              - As regulamentações de preços agora estão disponíveis na pesquisa de serviços. Algumas
                                              regulamentações ainda estão em fase de elaboração e estarão disponíveis o mais breve possível.
                                              
                                              <br><br>
                                              
                                              <b>21/09/2016</b> - Comunicamos que foi criado o serviço <b>650575 (MOTO FRETE PARA ENTREGA</b> 
                                              <b>E COLETA DE PEQUENAS CARGAS POR MEIO DE MOTOCICLETAS POR PVR (PONTO VALOR</b>
                                              <b>REFERÊNCIA))</b>.
                                              Caso haja dúvidas na sua utilização, favor consulta o <a href="http://10.36.70.76/spo/download/Outros arquivos/Volume 11 -  Motofrete  2016.pdf">Volume 11 - Serviços de Moto Frete</a>,
                                              divulgado pelo CADTERC. Neste volume consta modelo de Planilha de Orçamento para contratação
                                              utilizando este novo preço.
                                              
                                              <br><br>
                                              
                                              <b>29/04/2016</b> - Comunicamos que alguns itens dos Bancos de Preços, referentes
                                              ao mês de Março/2016, apresentam variações em relação a Janeiro de 2016,  que  são
                                              decorrentes de ajustes realizados nas composições de alguns
                                              equipamentos do Banco de Insumos.
                                              Essas correções foram realizadas em função de apontamentos feitos pela
                                              Auditoria realizada no Departamento de Valoração de Empreendimentos - TEV.
                                              
                                              <br><br>
                                              
                                              <b>28/07/2015</b> - Informamos que o Departamento de Valoração para Empreendimentos - TEV,
                                              por meio de contrato celebrado com a Fundação Instituto de Administração – FIA, realizou trabalho
                                              de Revisão e Atualização da Relação de Serviços Gerais, com o objetivo de agregar novos
                                              conhecimentos, tecnologia e aprimorar tecnicamente o conteúdo e a estruturação do Banco de
                                              Serviços Gerais da Sabesp, para o melhor atendimento à demanda por projetos, serviços e obras.
                                              <br>
                                              Assim, nesse Projeto foram revistos e atualizados os Termos de Referência de 24 (vinte e quatro)
                                              serviços, dentre eles destacamos:<br>
                                              &bull;&nbsp;Manutenção Predial;<br>
                                              &bull;&nbsp;Locação de acessórios para veículo;<br>
                                              &bull;&nbsp;Conservação de áreas verdes - Jardinagem;<br>
                                              &bull;&nbsp;Serviços de copeiragem (copeira/garçom);<br>
                                              &bull;&nbsp;Transporte e distribuição de água potável;<br>
                                              &bull;&nbsp;Locação de máquinas para fornecimento de bebidas quentes;<br>
                                              <br>
                                              As atividades realizadas para a revisão incluíram:
                                              &raquo;&nbsp;Identificação e análise das Especificações Técnicas e respectiva composição de preços, com o
                                              objetivo de identificar se estão condizentes com as boas práticas
                                              e quais deveriam ser revistas ou descartadas, bem como as necessidades de complementação;<br>
                                              &raquo;&nbsp;Levantamento de dados secundários (legislação, etc.), realização do benchmarking e
                                              análise do mercado fornecedor;<br>
                                              &raquo;&nbsp;Visitas a Unidades da Sabesp e entrevistas com técnicos e gestores, para entendimento das  
                                              necessidades e dos processos de trabalho e identificação das variáveis que compõem o custo;<br>
                                              &raquo;&nbsp;Definição e Elaboração do novo Modelo de Custos;<br>
                                              &raquo;&nbsp;Pesquisa e definição dos itens necessários e coleta de custos unitários de todos os itens
                                              (pesquisa de mercado).<br>
                                              <br>
                                              Para cada serviço revisto, os resultados obtidos foram consolidados em um Manual, contendo
                                              os novos Termo de Referência e Regulamentações de Preços e Critérios de Medição.
                                              Diante do exposto, solicitamos que antes da elaboração final da Planilha de Preços dos objetos
                                              listados acima, <b>seja feita uma consulta formal ao TEV para o esclarecimento de</b>
                                              <b>eventuais dúvidas.</b>
                                              <br><br>
                                              <b>10/03/2015</b> - O endereço do Sistema SPO foi alterado para <a href="http://10.36.70.76/spo">http://10.36.70.76/spo</a>.
                                              A partir de 16/03/2015 o endereço <a href="http://10.36.59.210/spo">http://10.36.59.210/spo</a> será desativado.
                                              </td></tr>
                                              
                                          </table>     
                                      </div>
                              </td></tr>
                        </table>
                        
                    
                    </td>
                    
                    <td width="40%" align="center">
                        <table width="100%" height="100%" border="0" style="background-color:#fff;">
                              <tr height="5%" bgcolor="#396da0"><td>&nbsp;</td></tr>
                              <tr height="95%">
                                  <td align="left" width="40%" style="padding: 20px;">
                                      <table border="0" width="100%" height="100%">
                                          <tr>
                                              <td>  
                                                  <form name="loginUsuario" id="loginUsuario" method="post" action="nav_conexao_sql.asp">
                                                      <table border="0" width="80%" align="center">
                                                      
                                                        <tr>
                                                            <td>
                                                                <div class="form-group">
                                                                    <label for="matricula">Matrícula:</label>
                                                                    <input type="text" class="form-control" required name="matricula" placeholder="Digite sua matrícula, com o dígito">
                                                                </div><br>
                                                                
                                                                <div class="form-group">
                                                                    <label for="senha">Senha</label>
                                                                    <input type="password" class="form-control" name="senha" placeholder="Digite sua senha">
                                                                </div><br>
                                                                
                                                                <div>
                                                                    <table width="100%">
                                                                        <tr>
                                                                            <td width="50%" align="left">
                                                                                <button type="submit" class="btn btn-success" onclick="document.loginUsuario.action = 'nav_conexao_sql.asp';">Segue</button>
                                                                            </td>
                                                                            <td width="50%" align="right">
                                                                                <!------    <button type="submit" class="btn btn-success" onclick="document.loginUsuario.action = 'email.asp';">Esqueci a senha</button>     ---->
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td colspan="2" align="center">
                                                                                &nbsp
                                                                            </td>
                                                                        </tr>
                                                                        
                                                                    </table>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        
                                                        <tr>
                                                            <td align="center" width="100%">
                                                                <br><br><br>
                                                                <a href="nav_conexao_sql.asp?modo=AD" class="btn btn-success btn-lg  btn-block">&nbsp&nbspENTRAR&nbsp&nbsp</a>
                                                            </td>
                                                        </tr>
                                                        
                                                      </table>    
                                                  </form>
                                               </td>
                                          </tr>
                                          <tr>
                                              <td>
                                                  <hr>
                                                  <table width="100%" border="0" align="center">
                                                  	<tr>
                                                  		<td width="40%" align="center">
                                                  			 <a href="cadastro_usuario.asp" class="btn btn-primary btn-sm">Cadastro de novo usuário</a>
                                                  		</td>
                                                  		<td width="30%" align="center">
                                                  			 <a href="aut_usuarios.asp" class="btn btn-primary btn-sm">Autorização (Gerente)</a>
                                                  		</td>
                                                  		<!----------
                                                  		<td width="30%" align="center">
                                                  			 <a href="Manual SPO.pdf" class="btn btn-primary btn-sm" target="_blank">Manual do Usuário</a>
                                                  		</td>
                                                  		----------->
                                                  		<td width="30%" align="center">
                                                  			 <a href="download/Diversos/Tutorial.zip" class="btn btn-primary btn-sm" target="_blank">&nbsp;&nbsp;&nbsp;Tutorial&nbsp;&nbsp;&nbsp;</a>
                                                  		</td>
                                                  	</tr>
                                                  </table>
                                                  <hr>
                                              </td>
                                          </tr>
                                          <tr>
                                              <td style="vertical-align: bottom;">
                                                  <b>SUPORTE:</b><br>
                                                  <b>E-mail:</b></b> bancodeprecos@sabesp.com.br<br>
                                                  <b>Telefones:</b> Julio - 3388-7272 / Waldyr - 3388-6331
                                              </td>
                                          </tr>
                                      </table> 
                                  </td>
                              </tr>
                        </table> 
                    </td>
                    
                    
                    <td width="30%" align="center" style="background-color:#396da0;">
                         
                          <table border="0" height="100%" cellpadding="0" cellspacing="0" width="100%" bgcolor="#FFFFF1">
                              <tr height="5%" bgcolor="#396da0" style="font-size:16px; color: #fff;"><td align="center">ORIENTAÇÕES</td></tr>
                              <tr height="95%" style="vertical-align: top;"><td>
                                      <table border="0" cellpadding="5" cellspacing="0" width="100%" bgcolor="#FFFFF1" style="font-size:12px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#3E2700">
                                         
                                          <tr>
                                              <td style="line-height:25px;">
                                                  <b>Lista de Materiais</b><br>
                                                  Nas solicitações de preços especiais de lista de materiais, estas devem estar conforme orientações
                                                  e padrão do arquivo: <br> <a href="download/diversos/Lista Padrão R4.xlsx">Lista de materiais</a>
                                          
                                                  <br><br>
                                                  
                                                  <b>Solicitação de Preços de Serviços Especiais</b><br>
                                                  A solicitação deverá ser encaminhada para o e-mail bancodeprecos@sabesp.com.br, acompanhada
                                                  de especificação técnica (normas, desenhos e outras informações pertinentes) e minuta de
                                                  regulamentação de preço e critérios de medição para o item solicitado.
                                          
                                      </table>
                              </td></tr>
                          </table>
                        
                    </td>
                </tr>
            </table>
        </div>
        
        <div style="background-color:#396da0; height: 25px; -webkit-border-bottom-right-radius:20px;-webkit-border-bottom-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            
        </div>
    </div>
    

</body>
</html>
