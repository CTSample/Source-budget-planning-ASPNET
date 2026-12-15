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
              
                    <script>                           
                          function PosicionarDiv(qual,e,campo,visivel,alterar,codu){
                              if (qual == "un"){
                                    var conteudo = document.getElementById("divEUN");
                              }
                              
                              codusuario = codu;
                              
                              if (visivel){
                                  conteudo.style.display = "block";
                                  conteudo.style.left = findPosX(campo)+2;
                                  conteudo.style.top = findPosY(campo) + 3 - $('#scrollTab').scrollTop();
                              }else{
                                  conteudo.style.display = "none";  
                              }
                              
                              if (alterar){
                                window.open("usuarios_sql.asp?TipoAltera=Codun&codusuario="+ codusuario +"&CodUN=" + campo.value);
                                //alert("usuarios_sql.asp?TipoAltera=Codun&codusuario="+ codusuario +"&CodUN=" + campo.value);        
                              }
                          }
                          
                          
                          //------------------------------------------------------------------
                            
                          function PDivUsuarios(visivel,cod){
                                var conteudo = document.getElementById("divUsuarios");
                                if (visivel){
                                  conteudo.style.left = PosX+20;
                                  conteudo.style.top  = PosY+5 - $('#scrollTab').scrollTop();
                          
                                  conteudo.style.display = "block";
                                  
                                  document.all.divUsuarios.innerHTML = "<table width=\"100%\">    <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:altuser = window.open(\'usuarios_sql.asp?TipoAltera=Nivel&codusuario="+ cod +"&NivelAcesso=0\');\">SEM ACESSO</td></tr>      <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:altuser = window.open(\'usuarios_sql.asp?TipoAltera=Nivel&codusuario="+ cod +"&NivelAcesso=2\');\">Planilha</td></tr> <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:altuser = window.open(\'usuarios_sql.asp?TipoAltera=Nivel&codusuario="+ cod +"&NivelAcesso=3\');\">Licitações</td></tr> <tr><td height=\"40\" align=\"center\" style=\"cursor: hand\" onclick=\"javascript:PDivUsuarios(false,0);\">CANCELAR</td></tr></table>";
                                  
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
            
                <%Session("menu") = "adm"%>
                <!--#include file="_menu.asp"-->
                
                <div style="background-color:#fff;width: 80%; align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
                  <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                      ADM
                  </div>
                  
                  <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;" align="center">
                  
                      <form method="post" action="usuarios.asp" name="usuarios">
                
                          <table width="40%" border="0" cellpadding="1" cellspacing="2">
                              <tr><td>
                                    <table border="0" width="100%">
                                    
                                          <tr bordercolor="#000099"> 
                                          	<td height="30" width="12%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>Nome: </b>
                                                </font>
                                          	</td>
                                          	<td height="30" width="88%">
                                          			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                          				  <input type="text" name="nome" size="60">
                                                </font>
                                          	</td>
                                          </tr>
                                          
                                          <tr bordercolor="#000099"> 
                                          	<td height="30" width="12%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>Matr: </b>
                                                </font>
                                          	</td>
                                          	<td height="30" width="88%">
                                          			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                          				  <input type="text" name="matr" size="20">
                                                </font>
                                          	</td>
                                          </tr>
                                          
                                          <tr bordercolor="#000099"> 
                                          	<td height="30" width="12%"> 
                                          		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                          				  <b>Unid.: </b>
                                                </font>
                                          	</td>
                                          	<td height="30" width="88%">
                                       				  <input type="text" name="unid" size="20"> &nbsp; 
                                                <input type="checkbox" name="cbexibirsenha"><font face="Arial, Helvetica, sans-serif" color="#000099" size="2">Exibir senha</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                <button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                                          	</td>
                                          </tr>
                                          
                                    </table>
                              </td></tr>
                          </table>  
                          
                          <br>
                          
                          <%
                          
                          'Lista das unidades------------------------------------------------
                          SQL = "select codun, nome from UnidadeNegocio where ativa=1 order by nome"
                          Set RS_Unid = CONN.Execute(SQL)
                          '-----------------------------------------------------------------
                          
                          
                          Nome = request("nome")
                          Matr = request("matr")
                          Unid = request("unid")
                          ExibirSenha = request("cbexibirsenha")
                          
                          if ((Trim(nome) <> "") or (Trim(Matr) <> "") or (Trim(Unid) <> "")) then
          
                              sql = "select u.codusuario, u.nome, u.codusuario, u.email, u.matricula, u.codgrupousuario, u.senha, un.nome as unid, u.validade, u.startlogin, nomegerente from usuario u, unidadenegocio un where u.codun=un.codun and u.desativado=0"
                              
                              if Trim(nome) <> "" then
                                 sql = sql & " and u.nome like '%"& Nome &"%' COLLATE Latin1_General_CI_AI"
                              end if
                              
                              if Trim(Matr) <> "" then
                                 sql = sql & " and u.matricula like '"& Matr &"%'"
                              end if
                              
                              if Trim(Unid) <> "" then
                                 sql = sql & " and un.nome like '"& Unid &"%'"
                              end if
                              
                              sql = sql & " order by un.nome, u.nome"
                              
                              set rs=conn.execute(sql)
                              
                              if rs.eof then
                                   response.write "Usuário não encontrado."
                                   response.end
                              else %>
                                   <div id="scrollTab" style="width: 95%;height: 450px;overflow-y: scroll;" align="center">
                                       <table border="1" width="90%" bgcolor="#FFFFFF" class="table table-sm table-bordered table-hover">
                                            <thead>
                                              <tr bgcolor="#D2D2D2">
                                                  <td width="3%">
                                                        <b>ID</b>
                                                  </td>   
                                                  <td width="14%">
                                                        <b>Nome</b>
                                                  </td>
                                                  <td width="7%">
                                                        <b>E-mail</b>
                                                  </td>
                                                  <td width="8%" align="center">
                                                        <b>Matr.</b>
                                                  </td>
                                                  <td width="8%" align="center">
                                                        <b>Unid</b>
                                                  </td>
                                                  <td width="10%" align="center">
                                                        <b>Nível</b>
                                                  </td>
                                                  <td width="10%" align="center">
                                                        <b>Senha</b>
                                                  </td>
                                                  <td width="5%" align="center">
                                                        <b>Validade</b>
                                                  </td>
                                                  <td width="5%" align="center">
                                                        <b>Últ Login</b>
                                                  </td>
                                                  <td width="5%" align="center">
                                                        <b>Revalidar</b>
                                                  </td>
                                                  <td width="14%" align="center">
                                                        <b>Gerente</b>
                                                  </td>
                                                  <td width="5%" align="center">
                                                        <b>Desativar</b>
                                                  </td>
                                              </tr> 
                                            </thead>
                                       <% 
                                       Do While Not rs.EOF
                                       %>
                                          
                                              <tr>
                                                  <td align="center" valign="middle">
                                                        <%=rs("codusuario")%>
                                                  </td>
                                                  <td valign="middle">
                                                        <%=rs("nome")%>
                                                  </td>
                                                  <td align="center"  valign="middle">
                                                        <%=rs("email")%>
                                                  </td>
                                                  <td align="center"  valign="middle">
                                                        <%=rs("matricula")%>
                                                  </td>
                                                  <td align="center"  valign="middle" style="cursor: hand" onclick="javascript:findPosX(this);findPosY(this);PosicionarDiv('un',event,this,true,false,<%=rs("codusuario")%>);">
                                                        <%=rs("unid")%>
                                                  </td>
                                                  <td align="center"  valign="middle" onclick="javascript:findPosX(this);findPosY(this);PDivUsuarios(true,<%=rs("codusuario")%>);" style="cursor: hand">
                                                        <%
                                                            Select Case rs("codgrupousuario")
                                                               Case 0
                                                                  Response.Write("Sem Acesso")
                                                               Case 2
                                                                  Response.Write("Planilha")
                                                               Case 3
                                                                  Response.Write("Licitações")
                                                               Case 10
                                                                  Response.Write("ADM")
                                                                Case 11
                                                                  Response.Write("Auditoria")
                                                            End Select
                                                        %>
                                                  </td>
                                                  <td align="center"  valign="middle">
                                                        <%
                                                        if ExibirSenha="on" then
                                                            Response.Write(rs("senha"))
                                                        else
                                                            Response.Write("&nbsp;")
                                                        end if
                                                        %>
                                                  </td>
                                                  <td align="center"  valign="middle">
                                                        <%=Right("0" & DatePart("d", rs("validade")),2) & "/" & Right("0" & DatePart("m", rs("validade")),2) & "/" & DatePart("yyyy", rs("validade"))%>
                                                  </td>
                                                  <td align="center"  valign="middle">
                                                        <%=Right("0" & DatePart("d", rs("startlogin")),2) & "/" & Right("0" & DatePart("m", rs("startlogin")),2) & "/" & DatePart("yyyy", rs("startlogin"))%>
                                                  </td>
                                                  <td align="center"  valign="middle">
                                                        <%if rs("validade")-now < 180 then%>
                                                            
                                                            <img src="img/refresh.png" border="0" style="cursor: hand" onclick="javascript:window.open('usuarios_senha_sql.asp?codusuario=<%=rs("codusuario")%>')">
                                                            
                                                            
                                                        <%else%>
                                                            &nbsp;
                                                        <%end if%>
                                                  </td>
                                                  
                                                  <td align="center"  valign="middle"><%=rs("nomegerente")%></td>
                                                                                                                                        
                                                  <td align="center"  valign="middle">
                                                        <img src="img/excluir3.png" border="0" style="cursor: hand" onclick="javascript:window.open('usuarios_sql.asp?TipoAltera=Desativ&codusuario=<%=rs("codusuario")%>');">
                                                  </td>
                                                  
                                              </tr> 
                                          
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
                      
                      </form>
            
                  </div>
                </div>
            
            </body>
      <html>
      
      
      
      
      <div id="divEUN" style="position: absolute;">                                                       
                        
        <select name="EUN" style="background-color:#FAFBDC;width=10px" onchange="javascript:PosicionarDiv('un',event,this,false,true,codusuario);" onBlur="javascript:PosicionarDiv('un',event,this,false,false)">
            <%RS_Unid.MoveFirst%>
            <%While Not RS_Unid.eof%>
               <option value="<%=RS_Unid("codun")%>"><%=RS_Unid("Nome")%></option>
            <%  
            RS_Unid.MoveNext
            Wend
            %>
        </select>
        
      </div>
      
      
      
      
<%   
  else
      Response.redirect("bemvindo.asp")
      
  end if
%>


<div id="divUsuarios"  style="background-color: #FFFFF1;width: 150;height: 180;overflow: auto;position: absolute;border-style:solid;border-width:thin;border-color:#FF0000">
    
</div>

<script>

    var divEUN = document.getElementById("divEUN");
        
    divEUN.style.display = "none";
    PDivUsuarios(false,0);
    
</script>