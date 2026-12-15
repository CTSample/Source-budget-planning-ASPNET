<!--#include file="include/DBConnect.inc"-->
<%
gerente = Request.ServerVariables("LOGON_USER")
gerente = Right(gerente,len(gerente)-inStr(gerente,"\"))


sql = "select top 1 LoginGerente, NomeGerente, DATALENGTH(nome) as tamSigla, nome, left(nome,2) as super from UnidadeNegocio where ativa=1 and LoginGerente='"& gerente &"'"
set rsGerente=conn.execute(sql)

if rsGerente.eof then
   %> Você não está cadastrado como gerente! <br><br> <a href="Tutorial.pdf">Tutorial</a><%
   rsGerente.Close()
else


                    'Lista todas as unidades que o gerente tem acesso
                    sql = "select Nome from UnidadeNegocio where LoginGerente='" & gerente & "'"
                    set rsUnids=conn.execute(sql)
                    
                    'Monta o sql com todas as unidades
                    sql = "select distinct u.nome, u.codusuario, u.matricula, u.codgrupousuario, un.nome as unid, u.validade, d.DtSolic"
                    sql = sql & " from UnidadeNegocio un"
                    sql = sql & " INNER JOIN Usuario u ON un.CodUN=u.CodUN"
                    sql = sql & " LEFT JOIN DownloadBancos d ON u.codusuario=d.codusuario and d.AutorizData is Null"
                    sql = sql & " where u.desativado=0 and "
                    
                    Jatemunid = False
                    
                    Do While Not rsUnids.EOF
                    
                        if Jatemunid then
                           sql = sql & " or " 
                        end if
                        
                        sql = sql & " un.Nome like '" & rsUnids("Nome") & "%'"
                        
                        Jatemunid = True
                    
                    rsUnids.MoveNext
                    Loop
                    
                    sql = sql & " order by un.nome, u.nome"
                    set rs=conn.execute(sql)
                    
                    if rs.eof then
                         response.write "Não existem usuários cadastrados na sua unidade."
                         response.end
                    else %>
                    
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
                            
                                  <script>
                                        function liberaDownload(cod,aut){
                                            window.open("aut_usuarios_sql.asp?codusuario="+ cod +"&NivelAcesso=" + aut);
                                        }
                                        
                                        //---------------------------------------------------------------------------------------------------
                                        
                                        function PDivUsuarios(visivel,cod){
                                              var conteudo = document.getElementById("divUsuarios");
                                              if (visivel){
                                                conteudo.style.left = PosX+20;
                                                conteudo.style.top  = PosY + 5 - $('#scrollTab').scrollTop();
                                        
                                                conteudo.style.display = "block";
                                                
                                                document.all.divUsuarios.innerHTML = "<table width=\"100%\">    <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:altuser = window.open(\'aut_usuarios_sql.asp?codusuario="+ cod +"&NivelAcesso=0\');\">SEM ACESSO</td></tr>      <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:altuser = window.open(\'aut_usuarios_sql.asp?codusuario="+ cod +"&NivelAcesso=2\');\">Planilhas</td></tr> <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:altuser = window.open(\'aut_usuarios_sql.asp?codusuario="+ cod +"&NivelAcesso=3\');\">Licitações</td></tr> <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:PDivUsuarios(false,0);\">CANCELAR</td></tr></table>";
                                                
                                              }
                                              else{
                                                conteudo.style.display = "none";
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
                              
                                  </script>
              
                          </head>
                          <body>
                          
                          <%Session("menu") = "Inicio"%>
                          <!--#include file="_menu.asp"-->
                          
                          <div style="background-color:#fff;width: 95%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
                          <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                              Autorização de Acesso
                          </div>
                          
                          
                          <div style="height: 50px;margin: auto;padding: 10px;">
                          &nbsp;&nbsp;&nbsp;<a href="Tutorial.pdf">Tutorial</a>
                          </div>
                          
                                                         
                         <div class="overflow-scroll" id="scrollTab" style="width: 100%;height: 78%;margin-top: 0px;" align="center">
                             <table border="1" width="85%" bgcolor="#FFFFFF" class="table table-bordered table-hover">
                             
                                 <thead>
                                    <tr style="background-color:#396da0;color: white;font-weight: 600"> 
                                        <td <%if ((rsGerente("tamSigla")=2) or (rsGerente("super")="EP")) then%> width="28%" <%else%> width="40%" <%end if%> >
                                              Nome
                                        </td>
                                        <td width="12%" align="center">
                                              Matr.
                                        </td>
                                        <td width="12%" align="center">
                                              Unid
                                        </td> 
                                        <td width="12%" align="center">
                                              Validade
                                        </td>
                                        <td width="12%" align="center">
                                              Nível
                                        </td>
                                        
                                        <td width="12%" align="center">
                                              Revalidar       
                                        </td>
                                        
                                        <%if ((rsGerente("tamSigla")=2) or (rsGerente("super")="EP")) then%> 
                                             
                                            <td width="12%" align="center">
                                                  Download dos Bancos
                                            </td>
                                             
                                        <%end if%>
                                        
                                    </tr> 
                                  </thead>
                                     
                             <% 
                             Do While Not rs.EOF
                             %>
                                    
                                  <tbody>
                                    <tr> 
                                        <td style="text-transform: uppercase;">
                                              <%=rs("nome")%>
                                        </td>
                                        <td align="center">
                                              <%=rs("matricula")%>
                                        </td>
                                        <td align="center">
                                              <%=rs("unid")%>
                                        </td> 
                                        <td align="center">
                                              <%=Right("0" & DatePart("d", rs("validade")),2) & "/" & Right("0" & DatePart("m", rs("validade")),2) & "/" & DatePart("yyyy", rs("validade"))%>
                                        </td>
                                        <td align="center" width="10%" onclick="javascript:findPosX(this);findPosY(this);PDivUsuarios(true,<%=rs("codusuario")%>);" style="cursor: hand">
                                              <button class="btn btn-success btn-sm">  
                                              <%
                                                  Select Case rs("codgrupousuario")
                                                     Case 0                                                                        
                                                        Response.Write("Sem Acesso")
                                                     Case 2
                                                        Response.Write("Planilhas")
                                                     Case 3
                                                        Response.Write("Licitações")
                                                     Case 10
                                                        Response.Write("ADM")
                                                  End Select
                                              %>
                                              </button>  
                                        </td>
                                        
                                        <td align="center">
                                              <%if rs("validade")-now < 180 then%>
                                                  
                                                  <img src="img/refresh.png" border="0" style="cursor: hand" onclick="javascript:window.open('aut_usuarios_senha_sql.asp?codusuario=<%=rs("codusuario")%>')">
                                                  
                                                  
                                              <%else%>
                                                  &nbsp;
                                              <%end if%>
                                        </td>
                                        
                                        <%if ((rsGerente("tamSigla")=2) or (rsGerente("super")="EP")) then%> 
                                             
                                            <td align="center">
                                            
                                                  <% if not ISNULL(RS("DtSolic")) then %>  
                                                      <button class="btn btn-success btn-sm" onclick="javascript:liberaDownload(<%=rs("codusuario")%>,'A')">
                                                            Autorizar
                                                      </button>
                                                  <% end if %>
                                                  
                                                  &nbsp;
                                                  
                                                  <% if not ISNULL(RS("DtSolic")) then %>  
                                                      <button class="btn btn-danger btn-sm" onclick="javascript:liberaDownload(<%=rs("codusuario")%>,'N')">
                                                            Negar
                                                      </button>
                                                  <% end if %>
                                            </td>
                                             
                                        <%end if%>
                                        
                                        
                                    </tr> 
                                  </tbody>
                             <%
                             rs.MoveNext
                        		 Loop
                        		 %>
                        		 
                        		 </table>
                    		 </div>
                    		 
                    		 
                    		 </body>
                    		 </html>
                    		 
                    <%
                    end if
                    
                    rs.Close()
                    
                    
                %>  
   
    <div id="divUsuarios"  style="background-color: #FFFFF1;width: 150;height: 180;overflow: auto;position: absolute;border-style:solid;border-width:thin;border-color:#FF0000">
    
    </div>
    
    <script>
      PDivUsuarios(false,0);
    </script>
   
    
   <%  
end if
%>

