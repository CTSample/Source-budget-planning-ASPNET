<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

  
	<%IF session("codgrupousuario")="10" THEN%>
	
          		<html>
          		<head>
          		<title></title>
          		<meta http-equiv="pragma" content="no-cache">
          		<meta charset="ISO-8859-1">
          		
          		<!--#include file="include/Crypt.inc" -->
          		
          		<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
                <link href="estilo.css" rel="stylesheet" type="text/css">
                <script src="bootstrap/js/popper.min.js"></script>
                <script src="bootstrap/js/bootstrap.min.js"></script>
                <script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>
                <!--
                <script src="https://code.jquery.com/jquery-3.5.1.js"></script>
                -->
              
              
          		
          		<script>
              		function readFile(file) {
                    const reader = new FileReader();
                    
                    document.getElementById("retornoARQ").value = "";
                    
                    reader.addEventListener('load', (event) => {
                          document.getElementById("retornoARQ").value = event.target.result;
                          document.getElementById("retornoEXT").value = file.name.split('.').pop().toLowerCase();
                          document.getElementById("convARQ").submit();
                    });
                    
                    reader.readAsBinaryString(file);
                  }
                  
          		</script>
          		
          		</head>
          		<body <% If request.form("retornoARQ") <> "" Then %> onload='$("#modalAviso").modal("show");' <%end if%>>
          		
          		<%Session("menu") = "adm"%>
              <!--#include file="_menu.asp"-->
    
          		<div style="background-color:#fff;width: 50%; align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
                  <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                      ADM
                  </div>
                  
                  <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
                      
                      <br>
                      <div align="center">
                      		<a href="usuarios.asp" class="btn btn-success btn-sm">Usuários</a>&nbsp;&nbsp;&nbsp;&nbsp;
                            <a href="unidades.asp" class="btn btn-success btn-sm">Unidades</a>&nbsp;&nbsp;&nbsp;&nbsp;
                      		<a href="adm_gerentes.asp" class="btn btn-success btn-sm">Gerentes</a>&nbsp;&nbsp;&nbsp;&nbsp;
                      		<a href="pesq_plans_licitas.asp" class="btn btn-success btn-sm">Situação Planilhas</a>&nbsp;&nbsp;&nbsp;&nbsp;
                            <a href="http://10.7.16.93/spo_antes_sap/pesq_plans_interno.asp" class="btn btn-success btn-sm">SPO Antes do SAP</a>&nbsp;&nbsp;&nbsp;&nbsp;
                            
                            <!----<a href="adm_reiniciarIIS.asp" class="btn btn-success btn-sm">Reiniciar IIS</a>&nbsp;&nbsp;&nbsp;&nbsp;    -->
                      		                                                                                                              
                      		<!----https://stackoverflow.com/questions/11235206/twitter-bootstrap-form-file-element-upload-button-->
                          
                            <label class="btn btn-success btn-sm" for="retorno">
                                <input id="retorno" type="file" NAME="retorno" accept=".lic,.orc,.ret,.spo" style="display:none"
                                    onchange="readFile(document.getElementById('retorno').files[0]);">                     
                                *.lic, *.orc, *.ret, *.spo
                            </label>
                          
                      		<form method="post" id="convARQ">
                        			<input type="hidden" id="retornoARQ" name="retornoARQ">
                        			<input type="hidden" id="retornoEXT" name="retornoEXT">
                          </form>
                          
                          <a href="listaArqsXML.asp" class="btn btn-success btn-sm">Arquivos XML Processados</a>&nbsp;&nbsp;&nbsp;&nbsp;
                          
                          <br><br>
                          
                          
                  		</div>
                  		                    
                      
                  		<%Set rsUser = Conn.Execute("select usuario.nome as nomeuser, un.nome as nomeun, codgrupousuario, convert(varchar(10), startlogin, 103) datalogin, convert(varchar(10), startlogin, 108) horalogin from usuario, unidadenegocio un where (usuario.codun = un.codun) and sessionid IN ("&Application("UsuariosAtuais")&"5) order by datalogin,horalogin desc")%>
                  			
                  			<div align="center">
                      			<div style="width: 85%;height: 450px;overflow-y: scroll;" align="center"> 
                          			<table border="1" width="100%" class="table table-sm table-bordered table-hover">
                              			<%Do While Not rsUser.EOF%>
                              				<tr style="font-size:13px">
                              					<td width="50%">
                              						<%=rsUser("nomeuser")%>
                              					</td>
                              					<td width="10%" align="center">
                              						<%=rsUser("nomeun")%>
                              					</td>
                              					<td width="10%" align="center">
                              						<%=rsUser("codgrupousuario")%>
                              					</td>
                              					<td width="30%" align="center">
                              						<%=rsUser("datalogin")%>-<%=rsUser("horalogin")%>
                              					</td>
                              				</tr>
                              			<%
                              			rsUser.MoveNext
                              			Loop
                              			rsUser.Close()
                              			%>
                          			</table>
                                    
                                    
                          	</div>
                      	</div>
                  		
                  		<br>
                        
                        <a href="download/diversos/Regulas Oper.zip">Reg. Oper.</a>
                        
                        <a href="down_banco_proj.asp">Banco Proj.</a>
                                        
          		
          		    </div>
          		    
          		</div>
          		
          		<!-- Modal -->
                <div class="modal fade" id="modalAviso" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                  <div class="modal-dialog modal-xl" role="document">
                    <div class="modal-content">
                      <div class="modal-header">
                        <h5 class="modal-title" id="modalAvisoLabel">Arquivo</h5>
                        <button type="button" class="btn btn-danger" data-dismiss="modal" aria-label="Fechar" onclick='$("#modalAviso").modal("hide");'>
                          <span aria-hidden="true">X</span>
                        </button>
                      </div>
                      <div class="modal-body" id="divDetalhes">
                            <%conteudo = replace(encripta(request.form("retornoARQ")),"wp","")%>
                            
                            <%if request.form("retornoEXT") = "lic" then%>
                                    <%if Len(conteudo) > 500 then%>
                                        <h5><b>Arquivo de Retorno</b></h5>
                                        <h6>ID Licitacao: <%=clng(trim(mid(conteudo,1,10)))%></h6>
                                        <h6>Cgc: <%=trim(mid(conteudo,11,50))%></h6>
                                        <h6>Nome Fantasia: <%=trim(mid(conteudo,61,250))%></h6>
                                        <h6>Razao Social: <%=trim(mid(conteudo,311,250))%></h6> 
                                    <%else%>
                                        <h5><b>Arquivo do SPO</b></h5>
                                        <h6>Nº Licitacao: <%=trim(mid(conteudo,73,50))%></h6>
                                        <h6>Título: <%=trim(mid(conteudo,122,251))%></h6>
                                        <h6>ID Unid Admin.: <%=trim(mid(conteudo,373,10))%></h6>
                                        <h6>Mês/Ano Lic.: <%=trim(mid(conteudo,383,7))%></h6>
                                        <h6>Mês/Ano Prop.: <%=trim(mid(conteudo,390,7))%></h6>
                                    <%end if%>
                            <%end if%>
                            
                            
                            <%if request.form("retornoEXT") = "ret" then
                                response.write(conteudo)
                            end if%>
                            
                            
                            <%if request.form("retornoEXT") = "orc" then
                            
                                if IsNumeric(mid(conteudo,24,40)) then
                                    nMult = 0
                                    qCaract = 56
                                    %>
                                    
                                    <h5><b>Arquivo de Retorno</b></h5>
                                    <table class="table table-sm table-bordered table-hover">
                                        <thead>
                                          <tr>
                                              <td>ID Lic.</td>
                                              <td>Frente</td>
                                              <td>N. Preço</td>
                                              <td>Quant.</td>
                                              <td>Valor</td>
                                          </tr>
                                        </thead>
                                    <%
                                      
                                              For i = 1 To Len(conteudo)
                                              
                                                 tx = mid(conteudo,(nMult*qCaract) + 1,qCaract)
                                                 
                                                 if mid(tx,1,1) = "" then
                                                    Exit For
                                                 end if
                                                 
                                                  %>
                                                  
                                                  <tr>
                                                      <td><%=clng(trim(mid(tx,1,10)))%></td>
                                                      <td><%=trim(mid(tx,49,12))%></td>
                                                      <td><%=trim(mid(tx,11,6))%></td>
                                                      <td><%=cdbl(trim(mid(tx,33,16)))%></td>
                                                      <td><%=cdbl(trim(mid(tx,17,16)))%></td>
                                                  </tr>
                                                  
                                                 <%
                                                 nMult = nMult + 1
                                                 
                                              Next
                                    %>
                                          
                                    </table>
                                    
                                    
                                    
                               <%else
                                    nMult = 0
                                    qCaract = 125
                               %>
                               
                                    <h5><b>Arquivo do SPO</b></h5>
                                    <table class="table table-sm table-bordered table-hover">
                                        <thead>
                                          <tr>
                                              <td>ID Lic.</td>
                                              <td>Item/N. Preço</td>
                                              <td>Descr.</td>
                                              <td>Unid.</td>
                                              <td>Quant.</td>
                                              <td>Valor</td>
                                          </tr>
                                        </thead>
                                        
                                        <%
                                      
                                              For i = 1 To Len(conteudo)
                                              
                                                 tx = mid(conteudo,(nMult*qCaract) + 1,qCaract)
                                                 
                                                 if mid(tx,1,1) = "" then
                                                    Exit For
                                                 end if
                                                 
                                                  %>
                                                  
                                                  <tr>
                                                      <td><%=clng(trim(mid(tx,1,11)))%></td>
                                                      <td><%=trim(mid(tx,12,12))%></td>
                                                      <td><%=trim(mid(tx,24,40))%></td>
                                                      <td><%=trim(mid(tx,64,15))%></td>
                                                      <td><%=cdbl(trim(mid(tx,79,16)))%></td>
                                                      <td><%=cdbl(trim(mid(tx,95,16)))%></td>
                                                  </tr>
                                                  
                                                 <%
                                                 nMult = nMult + 1
                                                 
                                              Next
                                        %>
                                    </table>
                                
                               <%end if%>
                                
                            <%end if%>
                            
                            
                            
                      </div>
                      <div class="modal-footer">
                          <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#modalAviso").modal("hide");'>Fechar</button>
                      </div>
                    </div>
                  </div>
                </div>
                
                
                
                 
                  <!-- Modal -AVISO-->
                  <div class="modal fade" id="aviso2" tabindex="-1" role="dialog" aria-labelledby="aviso2" aria-hidden="true">
                    <div class="modal-dialog modal-xl" role="document">
                      <div class="modal-content" style="box-shadow: 0 0 0 0px black;border: none;background-color: rgb(0,0,0,0)">
                        <div class="modal-body" id="divDetCalc" align="center">
                              <div class="spinner-border text-white" role="status" style="width: 5rem; height: 5rem;">
                                <span class="sr-only"></span>
                              </div>
                              <br><br>
                              <div style="-webkit-text-stroke-width: 0.8px;-webkit-text-stroke-color: #000;color: white;font-size: 2em;">
                                  <h5><b>SERVIÇOS ESPECIAIS</b></h5>
                                  <p>
                                  O cadastro de serviços especiais (codificação) deverá ser solicitado através do 1Doc (Serviços EPC > 5. Outros > 5.3 Outros). Deve ser anexado na solicitação um arquivo no formato Excel contendo a lista dos serviços necessários juntamente com suas composições, conforme modelo abaixo.
                                  Para solicitações de orçamentação, o fluxo permanece o mesmo, através do 1Doc (Serviços EPC > 1. Orçamentação).
                                  </p>
                                  
                                  <h5><b>CONVERSÃO DE PLANILHAS PARA O NOVO MODELO</b></h5>
                                  <p>
                                  Para contratações do SPO negociadas e finalizadas durante o período de blackout (ou seja, sem criação do contrato no SAP antes do go-live), será necessário o envio do ID da planilha e o de/para dos números de preços de serviços especiais, que deverão ser solicitados conforme acima.
                                  </p>

                              </div>
                        </div>
                      </div>
                    </div>
                  </div>
                  
                  
                  
                  
              
          		
          		</body>
          		</html>	
		

	<%END IF%>
  



