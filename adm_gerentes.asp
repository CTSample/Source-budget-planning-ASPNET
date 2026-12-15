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
              <script src="bootstrap/js/bootstrap.min.js"></script>
              
              <!--
              <script src="https://code.jquery.com/jquery-3.5.1.js"></script>
              -->
              
              <script src="jquery/jquery.js"></script>
              

            </head>
            <body>
            
                <%Session("menu") = "adm"%>
                <!--#include file="_menu.asp"-->
                
                <div style="background-color:#fff;width: 80%; align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
                  <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                      ADM
                  </div>
                  
                  <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;" align="center">
                  
                  
                      <form method="post" action="adm_gerentes.asp" name="gerente">
                
                          <table width="40%" border="0" cellpadding="1" cellspacing="2">
                              <tr><td>
                                    <table border="0" width="100%">
                                    
                                          <tr bordercolor="#000099" height="35"> 
                                          	<td width="12%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>Nome: </b>
                                                </font>
                                          	</td>
                                          	<td width="88%">
                                   				  <input type="text" name="nome" size="60" style="text-transform:uppercase">
                                          	</td>
                                          </tr>
                                          
                                          <tr bordercolor="#000099" height="35"> 
                                          	<td width="12%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>Login: </b>
                                                </font>
                                          	</td>
                                          	<td width="88%">
                                   				  <input type="text" name="login" size="40" style="text-transform:lowercase">
                                          	</td>
                                          </tr>
                                          
                                          <tr bordercolor="#000099" height="35"> 
                                          	<td width="12%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>Unid.: </b>
                                                </font>
                                          	</td>
                                          	<td width="88%">
                                       				  <input type="text" name="unid" size="20"> &nbsp; 
                                                      <button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                                          	</td>
                                          </tr>
                                          
                                    </table>
                              </td></tr>
                          </table>
                            
                      </form>
                      
                      
                      
                      <form method="post" action="adm_gerentes_sql.asp" name="gerentesql">
                          
                          <br>
                          
                          <%
                          
                          Nome = UCASE(request("nome"))
                          Login = LCASE(request("login"))
                          Unid = request("unid")

                          
                          if ((Trim(Nome) <> "") and (Trim(Login) <> "") and (Trim(Unid) <> "")) then
                              
                              'Verifica se é gerente em outra unidade  
                              sql = "select Nome from UnidadeNegocio where LoginGerente='" & Login & "'"
                              set rsLogin=conn.execute(sql)  
                              
                              'Verifica se a unidade existe e o login do gerente
                              sql = "select Nome, IsNull(LoginGerente,'SemGerente') as LoginGerente from UnidadeNegocio where nome = '" & Unid & "'"
                              set rsUnid=conn.execute(sql)
                              
                              
                              response.write (Nome & " (" & Login & ")<br><br>")
                              
                              
                              'Verifica se é gerente em outra unidade, se sim tira desta outra unidade
                              if rsLogin.eof then
                                   response.write (Nome & " ainda não é gerente de nenhuma unidade.<br><br>")
                                   UnAnts = "VAZIO"
                              else
                                   response.write (Nome & " é o atual gerente do das unidades abaixo. Ele será removido e colocado nas unidades solicitadas.<br><br>")
                                   response.write("<b>Unidades onde o gerente será excluído.</b><br><br>")
                                   %>                            
                                            <table border="0" width="60%"><tr><td align="center">
                                            <%
                                            complem = ""
                                            unids = 0
                                            
                                            Do While Not rsLogin.EOF
                                                
                                                if unids > 0 then complem = ", " end if
                                                
                                                response.write(complem & rsLogin("Nome"))
                                                UnAnts = UnAnts & complem & "'" & rsLogin("Nome")& "'" 
                                                
                                                unids = unids+1
                                                
                                            rsLogin.MoveNext
                                      		Loop
                                            %>
                                            </td></tr></table>
                                            <br>
                                    <%
                              end if
                              
                              'Verifica se a unidade existe, se sim, verifica se o campo LoginGerente está preenchido. 
                              'Se não, coloca o gerente solicitado, se sim, substitui o gerente em todas as unidades encontradas 
                              if rsUnid.eof then
                                   response.write ("Unidade <b>"& Unid &"</b> não encontrada.")
                              else
                                    response.write("<b>Unidades que serão setadas com o gerente solicitado.</b><br><br>")
                                    
                                    if ((Trim(rsUnid("LoginGerente")="")) or (Trim(rsUnid("LoginGerente")) = "SemGerente")) then
                                        response.write (rsUnid("Nome"))
                                        Uns = "'" & rsUnid("Nome") & "'"
                                    else
                                        'response.write(rsUnid("LoginGerente"))
                                        
                                        'Verifica todas as unidades com o gerente atual
                                        sql = "select codun, Nome from UnidadeNegocio where LoginGerente='" & rsUnid("LoginGerente") & "'"
                                        set rsUnids=conn.execute(sql)
                                        
                                        if rsUnids.eof then
                                        
                                            response.write ("Unidade sem gerente." & rsUnid("Nome"))
                                            
                                        else%>
                                            <table border="0" width="60%"><tr><td align="center">
                                            <%
                                            complem = ""
                                            unids = 0
                                            
                                            Do While Not rsUnids.EOF
                                                
                                                if unids > 0 then complem = ", " end if
                                                
                                                response.write(complem & rsUnids("Nome"))
                                                Uns = Uns & complem & "'" & rsUnids("Nome")& "'" 
                                                
                                                unids = unids+1
                                                
                                            rsUnids.MoveNext
                                      		Loop
                                            %>
                                            </td></tr></table>
                                            <%
                                            
                                        end if 
                                    end if
                                    
                                    %>
                                    
                                    <input type="hidden" name="nome2" value="<%=Nome%>">
                                    <input type="hidden" name="login2" value="<%=Login%>">
                                    <input type="hidden" name="unid2" value="<%=Uns%>">
                                    <input type="hidden" name="UnAnts" value="<%=UnAnts%>">
                                    
                                    <br><br>
                                    <button type="submit" class="btn btn-success btn-md">Alterar</button>
                                    
                                    <%
                                    
                              end if
                              
                              
                          end if
                          
                          %> 
                          
                     </form> 
                      
                      
            
                  </div>
                </div>
            
            </body>
      <html>
      
<%
  else
      Response.redirect("bemvindo.asp")
      
  end if
%>




