<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%IF session("codgrupousuario")="10" THEN%>
      <html>
            <head>                    
              <title></title>
              <meta http-equiv="pragma" content="no-cache">
                <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
                <link href="estilo.css" rel="stylesheet" type="text/css">
                <script src="bootstrap/js/popper.min.js"></script>
                <script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>
                <script src="bootstrap/js/bootstrap.min.js"></script>
                
                <!--
                <script src="https://code.jquery.com/jquery-3.5.1.js"></script>
                -->
                
                <script>
                <!--#include file="Ajax/ajax.js"-->
                
             
                
                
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
                
                function incluirUsuarios(co){
                    $(".marcar").each(
                        function() {
                          if (this.id != "idmestre"){
                             if (this.checked == true){
                                //alert(this.value+" - "+document.getElementById("opc"+this.value).checked);
                                //alert(this.value+" - "+co);
                                $.post("sysorc_acesso_contrata.asp", { tipo: "INC", codusuario: this.value, codorcamento: co});
                             } 
                          }
                        } 
                    );
                    
                    setTimeout(function(){ document.location.reload(true); }, 1000);
                }
                
                //---------------------------------------------------------------------------------------------------
                
                </script>
                
            </head>
            <body>
            
            
            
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
                                                'sql = sql & " where un.codUN <> " & Session("codUN") 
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
                                        <input type="hidden" name="codOrcSelec" id="codOrcSelec" value="">
                                        <button type="button" class="btn btn-success" data-dismiss="modal" onclick='incluirUsuarios(document.getElementById("codOrcSelec").value);'>Incluir usuários selecionados</button>
                                        &nbsp;&nbsp;
                                        <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick='$("#modalUsers").modal("hide");'>Fechar</button>
                                    </div>
                                  </div>
                                </div>
                              </div>
            
            
            
            
                
                <%Session("menu") = "adm"%>
                <!--#include file="_menu.asp"-->
                
                <div style="background-color:#fff;width: 85%; align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
                  <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                      ADM
                  </div>
                  
                  <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;" align="center">
            
                      <form method="post" action="pesq_plans_licitas.asp" name="pesq_plans_licitas">
                
                          <table width="40%" border="0" cellpadding="1" cellspacing="2" bordercolordark="#0000CC" bordercolorlight="#9999FF" bordercolor="#000099">
                              <tr><td>
                                    <table border="0" width="100%">
                                    
                                          <tr bordercolor="#000099"> 
                                          	<td height="30" width="25%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>ID Planilha: </b>
                                                </font>
                                          	</td>
                                          	<td height="30" width="75%">
                                          			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                          				  <input type="text" name="ID" size="20">
                                                </font>
                                          	</td>
                                          </tr>      
                                          
                                          <tr bordercolor="#000099"> 
                                          	<td height="30" width="25%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>ME: </b>
                                                </font>
                                          	</td>
                                          	<td height="30" width="75%">
                                          			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                          				  <input type="text" name="ReqME" size="20">
                                                </font>
                                          	</td>
                                          </tr>                                                                                    
                                          
                                          <tr bordercolor="#000099"> 
                                          	<td height="30" width="25%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>Número Licitação: </b>
                                                </font>
                                          	</td>
                                          	<td height="30" width="75%">
                                          			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                          				  <input type="text" name="NL" size="20">
                                                </font>
                                          	</td>
                                          </tr>
                                          
                                          <tr bordercolor="#000099"> 
                                          	<td height="30" width="25%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>RC SAP: </b>
                                                </font>
                                          	</td>
                                          	<td height="30" width="75%">
                                       				  <input type="text" name="RC" size="20"> &nbsp; 
                                                <button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                                          	</td>
                                          </tr>  
                                          
                                          
                                                                                                                                                                        
                                          
                                    </table>
                              </td></tr>
                          </table>
                          
                          </form>  
                          
                          <br>
                          
                          <%
                          
                          ID = request("ID")
                          NL = request("NL")
                          RC = request("RC")
                          ReqME = request("ReqME")                          
                          
                          if ((Trim(ID) <> "") or (Trim(NL) <> "") or (Trim(RC) <> "") or (Trim(ReqME) <> "")) then
                          
                              'Lista das unidades------------------------------------------------
                              SQL = "select codun, nome from UnidadeNegocio where ativa=1 order by nome"
                              Set RS_Unid = CONN.Execute(SQL)
                              '-----------------------------------------------------------------  
          
                              sql = "select o.CodOrcamento, o.Descricao, o.DtCriacao, o.DataI0, uCriaOrc.nome as usuCriaPlan, unCriaOrc.Nome as unidCriaPlan,"
                              sql = sql & " unAdmin.Nome as unidAdmin, unLicita.Nome as unidLicita, s.id as idLicita, s.ReqME, s.Numero, s.RC_SiiS, s.MesAnoLicitacao, s.MesAnoProposta, s.Fechada," 
                              sql = sql & " s.Dt_Cadastro, uCriaLic.nome as usuCriaLic, unCriaLic.Nome as unidCriaLic, unAutorizLic.Nome as unidAutorizLic, s.Ativa, tpOrc.Nome as tpOrc, IsNull(SPOHana,0) as SPOHana"
                              sql = sql & " from Orcamento o"
                              sql = sql & " inner join TipoOrcamento tpOrc ON o.CodTipoOrcamento=tpOrc.CodTipoOrcamento"
                              sql = sql & " left join SysOrcLicitacao s ON o.CodOrcamento=s.CodOrcamento"
                              sql = sql & " left join Usuario uCriaOrc ON o.CodCriador=uCriaOrc.codUsuario"
                              sql = sql & " left join UnidadeNegocio unCriaOrc ON o.CodUN=unCriaOrc.CodUN"
                              sql = sql & " left join UnidadeNegocio unAdmin ON o.CodAdmin=unAdmin.CodUN"
                              sql = sql & " left join UnidadeNegocio unLicita ON o.CodUNLicit=unLicita.CodUN"
                              sql = sql & " left join Usuario uCriaLic ON s.CodCriador=uCriaLic.codUsuario"
                              sql = sql & " left join UnidadeNegocio unCriaLic ON s.CodUNCria=unCriaLic.CodUN"
                              sql = sql & " left join UnidadeNegocio unAutorizLic ON s.CodUNAutoriz=unAutorizLic.CodUN" 
                              sql = sql & " where not o.CodOrcamento is null" 
                              
                              if Trim(ID) <> "" then
                                 sql = sql & " and o.codorcamento = "& ID
                              end if
                              
                              if Trim(NL) <> "" then
                                 sql = sql & " and s.numero like '%"& NL &"%'"
                              end if
                              
                              if Trim(RC) <> "" then
                                 sql = sql & " and s.RC_SiiS like '%"& RC &"%'"
                              end if   
                              
                              if Trim(ReqME) <> "" then
                                 sql = sql & " and s.ReqME like '%"& ReqME &"%'"
                              end if   
                              
                              sql = sql & " order by o.CodOrcamento DESC"
                                                         
                              set rs=conn.execute(sql)
                              
                              if rs.eof then
                                   response.write "Não encontrado."
                                   response.end
                              else %>
                                   <div style="width: 95%;height: 440px;overflow-y: scroll;" align="center"> 
                                       <table border="1" width="95%" bgcolor="#FFFFFF">
                                       <% 
                                       Do While Not rs.EOF
                                       %>
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>ID</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("codorcamento")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Descrição</b>
                                                  </td>
                                                  <td>
                                                        <table border="0" width="100%">
                                                            <tr>
                                                                <td>
                                                                    <%=rs("Descricao")%>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <%if len(rs("unidCriaLic")) > 0 then%>
                                                                        <input type="text" value="" size="65" id="novadescr_<%=rs("codorcamento")%>" name="novadescr_<%=rs("codorcamento")%>"> <input type="button" class="btn btn-success btn-sm" value="AlterarDescr" onclick="javascript:window.open('pesq_plans_licitas_sql.asp?oq=Descr&co=<%=rs("codorcamento")%>&valor=' +    document.getElementById('novadescr_<%=rs("codorcamento")%>').value    )">
                                                                        (*Máximo de 256 caracteres)
                                                                    <%end if%>     
                                                                </td>
                                                            </tr>
                                                        </table>
                                                        
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Criação da Planilha</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("DtCriacao")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>I0</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("DataI0")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Criador da Planilha</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("usuCriaPlan")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Unid. Criadora da Planilha</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("unidCriaPlan")%>
                                                        <select name="unCriaPlan" style="background-color:#FAFBDC;width=10px" onchange="javascript:window.open('pesq_plans_licitas_sql.asp?oq=unCriaPlan&co=<%=rs("codorcamento")%>&valor=' + this.value )">
                                                            <%RS_Unid.MoveFirst%>
                                                            <%While Not RS_Unid.eof%>
                                                               <option value="<%=RS_Unid("codun")%>"><%=RS_Unid("Nome")%></option>
                                                            <%  
                                                            RS_Unid.MoveNext
                                                            Wend
                                                            %>
                                                        </select>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Admin.</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("unidAdmin")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Unid. Resp. Licitação</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("unidLicita")%>
                                                  </td>
                                              </tr>
                                              
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Orçamento de:</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("tpOrc")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#E0FFB5">
                                                        <b>Versão S4:</b>
                                                  </td>
                                                  <td>
                                                        <%if rs("SPOHana") = 0 then%>
                                                            Não
                                                        <%else%>
                                                            Sim
                                                        <%end if%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>ID da Licitação</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("idLicita")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Licitação Ativa</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("Ativa")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Número da Licitação</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("Numero")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>RC SAP</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("RC_SiiS")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Req ME</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("ReqME")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Data Cad. Licitação</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("Dt_Cadastro")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Mês/Ano Licitação</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("MesAnoLicitacao")%>
                                                        
                                                        <%
                                                        
                                                            if len(rs("unidCriaLic")) > 0 then
                                                                  sql_i0 = "select CodFrente from FrenteServico where CodOrcamento="& rs("codorcamento") &" and not CodServico IN (select CodServicoEspecial from ServicoEspecial where CodOrcamento="& rs("codorcamento") &")"
                                                                  set rs_i0=conn.execute(sql_i0)
                                                                  
                                                                  if rs_i0.eof then
                                                                     %> <input type="text" value="" size="10" id="novoi0_<%=rs("codorcamento")%>" name="novoi0_<%=rs("codorcamento")%>"> <input type="button" value="Alterar" class="btn btn-success btn-sm" onclick="javascript:window.open('pesq_plans_licitas_sql.asp?oq=i0&co=<%=rs("codorcamento")%>&valor=' +    document.getElementById('novoi0_<%=rs("codorcamento")%>').value    )"> <% 
                                                                  end if
                                                                  
                                                                  rs_i0.Close()
                                                            end if
                                                        
                                                        %>
                                                        
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Mês/Ano Propostas</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("MesAnoProposta")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Licitação Encerrada</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("Fechada")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Criador da Licitação</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("usuCriaLic")%>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Unid. Criadora da Licitação</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("unidCriaLic")%>
                                                        <select name="unCria" style="background-color:#FAFBDC;width=10px" onchange="javascript:window.open('pesq_plans_licitas_sql.asp?oq=unCria&co=<%=rs("codorcamento")%>&valor=' + this.value )">
                                                            <%RS_Unid.MoveFirst%>
                                                            <%While Not RS_Unid.eof%>
                                                               <option value="<%=RS_Unid("codun")%>"><%=RS_Unid("Nome")%></option>
                                                            <%  
                                                            RS_Unid.MoveNext
                                                            Wend
                                                            %>
                                                        </select>
                                                  </td>
                                              </tr>
                                              
                                              <tr> 
                                                  <td width="20%" bgcolor="#FFFFD3">
                                                        <b>Unid. Autorizada</b>
                                                  </td>
                                                  <td>
                                                        <%=rs("unidAutorizLic")%>
                                                        <select name="unAut" style="background-color:#FAFBDC;width=10px" onchange="javascript:window.open('pesq_plans_licitas_sql.asp?oq=unAut&co=<%=rs("codorcamento")%>&valor=' + this.value )">
                                                            <%RS_Unid.MoveFirst%>
                                                            <%While Not RS_Unid.eof%>
                                                               <option value="<%=RS_Unid("codun")%>"><%=RS_Unid("Nome")%></option>
                                                            <%  
                                                            RS_Unid.MoveNext
                                                            Wend
                                                            %>
                                                        </select>
                                                  </td>
                                              </tr>
                                              
                                              
                                              
                                              <%if Request("ID") <> "" then%>
                                              
                                                        <tr> 
                                                            <td width="20%" bgcolor="#FFFFD3">
                                                                  <b>Usuários Autoriz.</b>
                                                                  <div align="left"><button type="button" class="btn btn-primary btn-sm" onclick='document.getElementById("codOrcSelec").value="<%=RS("codorcamento")%>";$("#modalUsers").modal("show");'>Incluir usuários</button></div>
                                                            </td>
                                                            <td>
                                                                  <div align="left" style="width: 50%;padding: 5px;align:left;height: 60%;">
                                          			       
                                                        			       <h7>&nbsp;</h7>
                                                        			       <%
                                                        			        sql = "select u.nome, u.email, un.Nome as unid, u.codusuario, l.codorcamento from SysOrcLicitacao l"
                                                                            sql = sql & " inner join Usuario u ON CHARINDEX('[' + CAST(u.codUsuario AS VARCHAR) + ']', l.UsuariosAutoriz) > 0"
                                                                            sql = sql & " inner join UnidadeNegocio un ON u.CodUN=un.CodUN"
                                                                            sql = sql & " where l.CodOrcamento=" & ID
                                                                            sql = sql & " order by u.nome"                     
                                                                            
                                                            					set rsuaut = conn.Execute(sql)
                                                            					%>
                                                                					
                                                        			       <ul align="left" class="list-group" style="width: 100%;height: 180px;overflow-y: scroll;font-size:11px;">
                                                        			          <%do while not rsuaut.eof%>
                                                        			               <div class="row" style="width: 100%;">
                                                        			               
                                                        			                   <div class="col-10"> 
                                                                			               <li class="list-group-item" style="height: 20px;padding-top: 0 !important;padding-right: 0 !important;padding-left: 5 !important;">  
                                                                                          <img src="img/excluir2.png" width="11px" style="cursor: hand;" onclick='$.post("sysorc_acesso_contrata.asp", { tipo: "EXC", codusuario: "<%=rsuaut("codusuario")%>", codorcamento: "<%=rsuaut("codorcamento")%>" });setTimeout(function(){ document.location.reload(true); }, 1000);'> 
                                                                                          &nbsp; <%=Left(UCase(rsuaut("nome")),20)%>... (<%=rsuaut("email")%> / <%=rsuaut("unid")%>)
                                                                                          
                                                                                     </li>  
                                                                                 </div>
                                                                                 
                                                                             </div>
                                                                             
                                                                    				 <%rsuaut.movenext%>
                                                                    				 
                                                                				<%loop%> 
                                                                         </ul>
                                                                     
                                                                 </div>
                                                            </td>
                                                        </tr>
                                              
                                              <%end if%>
                                              
                                              
                                              <tr><td>&nbsp;</td><td>&nbsp;</td></tr>
                                              
              
                                          
                                       <%
                                       rs.MoveNext
                                  		 Loop
                                  		 %>
                                  		 
                                  		 </table>
                              		 </div>
                              		 
                              <%
                              end if

                              rs.Close()
                              
                              
                          end if
                          
                          %>  
                  
                  </div>
                  
                </div>
                
                
            
                
                
            
            </body>
      <html>
      
<%
  else
      Response.redirect("bemvindo.asp")
      
  end if
%>