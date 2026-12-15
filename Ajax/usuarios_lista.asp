<!--#include virtual="spohana/include/DBConnect.inc"-->


<%
'Traz a acentuação corretamente.
Response.Charset="ISO-8859-1"                                                                                                             

codun = request("codun")


%>


            
            <table border="1" width="100%" id="usuarios" cellpadding="0" cellspacing="3" bgcolor="#FFFFF1">     
                            
                        <tr><td colspan="2">&nbsp</td></tr>
                        <tr><td colspan="2" align="center">
                            <input class="marcar" class="form-check-input" type="checkbox" value="" id="idmestre" onchange="javascript: marcardesmarcar(this);">
                            <label class="form-check-label" for="idmestre">Todos</label>
                        </td></tr>
                        <tr><td colspan="2">&nbsp</td></tr>
                        <%
                            'Usuários
                            sql = "select UPPER(nome) as Nome, codusuario from usuario where codun=" & codun & " order by Nome"
                            set objuser = Conn.Execute(sql)
 
                            while not objuser.EOF
                        %>
                            
                            <tr style="font-size:13px;">
                                <td width="85%">
                                    
                                    <div class="form-check">
                                      <input class="marcar" class="form-check-input" type="checkbox" value="<%=objuser("codusuario")%>" id="id<%=objuser("codusuario")%>">
                                      <label class="form-check-label" for="id<%=objuser("codusuario")%>">
                                          <%=objuser("Nome")%>
                                      </label>
                                    </div>
                                    
                                </td>
                                <td width="15%" valign="middle">
                                    <div class="form-check form-switch">
                                      <input class="form-check-input" class="opc" type="checkbox" id="opc<%=objuser("codusuario")%>">
                                    </div>
                                </td>
                            </tr>
                        
                        <%  
                            objuser.MoveNext
                            wend
            
                            objuser.close
                            set objuser = nothing                              
                        %>
                        
                        <tr><td colspan="2">&nbsp</td></tr>
                  
            </table>
            
            
      
                        
                        
                        
        
                  