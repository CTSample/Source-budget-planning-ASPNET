<!--#include virtual="spohana/include/DBConnect.inc"-->


<%
'Traz a acentuação corretamente.
Response.Charset="ISO-8859-1"                                                                                                             

codorcamento = request("codorcamento")
codfrente = request("codfrente")
linha = request("linha")
filtro = request("filtro")
%>



      <table width="100%" border="0" style="background-color:#eee;"> 
            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size=15px;">
                <td>
                   &nbsp;<b>Inclusão de Grupo de Mercadorias</b>
                </td>
                <td align="right">
                   <button type="button" class="btn btn-danger" onclick="javascript:PDivGM(false);">
                        X
                   </button>&nbsp;
                </td>
            </tr>
      </table>
      
      <div name="x" style="overflow: auto;height: 35;border-top: #000 2px solid;" valign="bottom">   
        
            <table width="100%">     
                  <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;height: 30;">
                      <td width="20%">
                          <b>&nbsp;&nbsp;&nbsp;Filtro</b>
                      </td>
                      <td width="80%">
                          <input type="Text" id="codserv" value="<%=filtro%>" size="25" maxlength="20" onKeyPress="javascript:pesqGM(event, <%=linha%>,<%=codorcamento%>,'<%=codfrente%>',this.value);">
                      </td>
                  </tr>
                        
            </table>
            
      </div>
      
      <div name="x" style="overflow: auto;height: 210px;border-top: #000 2px solid;padding: 6px;">      
            <table width="100%" id="gm" class="table table-sm table-borderless table-hover">
                            <thead>     
                            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;">
                                <td width="79%">
                                    <b><i>INVESTIMENTO</i></b>
                                </td>
                            </tr>
                            </thead>
                        
                        <%
                            'GRUPO DE MERCADORIAS INVESTIMENTO
                            sql = "select GrpMercad, DescrComp from SiiSGrpMercad where GrpMercad = 'SERV0110' and DescrComp like '%" & filtro & "%' COLLATE Latin1_General_CI_AI order by GrpMercad"
                            set objGM = Conn.Execute(sql)
 
                            while not objGM.EOF
                        %>
                        
                            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;" tipo="GM" onmouseover="SelecLinha(this)" onmouseout="UnSelecLinha(this)">
                                <td width="79%" style="cursor: hand;" onclick="javascript:atualizaGM('<%=linha%>','<%=objGM("DescrComp")%>','<%=objGM("GrpMercad")%>','<%=codfrente%>','<%=codorcamento%>');">
                                    <%=objGM("DescrComp")%>
                                </td>
                            </tr>
                        
                        <%  
                            objGM.MoveNext
                            wend
            
                            objGM.close
                            set objGM = nothing                              
                        %>
                        
                        
                        
                            <thead>
                            <tr><td>&nbsp;</td></tr>
                            
                            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;">
                                <td width="79%">
                                    <b><i>DESPESA</i></b>
                                </td>
                            </tr>
                            </thead>
                        
                        
                        <%
                            'GRUPO DE MERCADORIAS DESPESA
                            sql = "select GrpMercad, DescrComp from SiiSGrpMercad where GrpMercad <> 'SERV0110' and (Ativo=1 or Ativo is Null) and DescrComp like '%" & filtro & "%' COLLATE Latin1_General_CI_AI order by DescrComp"
                            'sql = "select GrpMercad, DescrComp from SiiSGrpMercad where GrpMercad <> 'SERV0110' and DescrComp like '%" & filtro & "%' COLLATE Latin1_General_CI_AI order by DescrComp"
                            set objGM = Conn.Execute(sql)
 
                            while not objGM.EOF
                        %>
                        
                            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;" tipo="GM">
                                <td width="79%" style="cursor: hand;" onclick="javascript:atualizaGM('<%=linha%>','<%=objGM("DescrComp")%>','<%=objGM("GrpMercad")%>','<%=codfrente%>','<%=codorcamento%>');">
                                    <%=objGM("DescrComp")%>
                                </td>
                            </tr>
                        
                        <%  
                            objGM.MoveNext
                            wend
            
                            objGM.close
                            set objGM = nothing                              
                        %>
                  
            </table>
      </div>
                        
                        
                        
        
                  