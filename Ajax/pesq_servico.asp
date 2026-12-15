<!--#include virtual="spohana/include/DBConnect.inc"-->


<%
'Traz a acentuação corretamente.
Response.Charset="ISO-8859-1"                                                                                                             

codorcamento = request("codorcamento")
codfrente = request("codfrente")

if (right(codfrente,6) = "000000") then
    cf = CStr(Cint(left(codfrente,2)))
else
    cf = CStr(Clng(left(codfrente,6)))
end if

cs = request("cs")
ds = request("ds")
%>


      <table width="100%" border="0" style="background-color:#eee;"> 
            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:15px;">
                <td>
                   &nbsp;<b>Inclusão de Serviço (Pressione enter para pesquisar)</b>
                </td>
                <td align="right">
                   <button type="button" class="btn btn-danger" onclick="javascript:PDivPS(false);">
                        X
                   </button>&nbsp;
                </td>
            </tr>
      </table>
      
      
     <div name="x" style="overflow: auto;height: 55;border-top: #000 2px solid;border-bottom: #000 2px solid;">   
        
            <table width="100%">     
                  <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;">
                      <td width="25%">
                          <b>N. Preço</b>
                      </td>
                      <td  width="75%">
                          <b>Descrição do Serviço</b>
                      </td>
                  </tr>
                  
                  <tr>
                      <td  width="25%">
                          <input type="Text" id="codserv" value="" size="15" maxlength="10" onKeyPress="javascript:pesq(event,'<%=codorcamento%>','<%=codfrente%>')">
                      </td>
                      <td  width="75%">
                          <input type="Text" id="descrserv" value="" size="40" maxlength="40" onKeyPress="javascript:pesq(event,'<%=codorcamento%>','<%=codfrente%>')">
                      </td>
                  </tr>
                        
            </table>
            
      </div>
      
      
          <div name="x" style="overflow: auto;height: 27px;border-bottom: #000 2px solid;">
          <table width="96.5%">     
                   <tr style="font-size:13px;">
                        <td width="15%" align="center">
                            <b>N. Preço</b>
                        </td>
                        <td width="50%">
                            <b>Descrição</b>
                        </td>
                        <td width="10%" align="center">
                            <b>Unid.</b>
                        </td>
                        <td width="15%" align="right">
                            <b>Valor</b>
                        </td>
                        <td width="10%" align="center">
                            &nbsp;
                        </td>
                                          
                   </tr>
          </table>
          </div>
          
          
          <div name="listaserv" style="overflow: auto;height: 210px;">
                <table width="100%" id="ps" class="table table-sm table-borderless table-hover">     
                                  
                   <%
                       if cs<>"" or ds<>"" then
                       
                           'sql = "select s.CodServico, s.CodServicoSiiS, s.DescrSiiS, s.Descricao, um.nome as unid, ps.precounitario"
                           'sql = sql + " from servico s"
                           'sql = sql + " inner join precoservico ps ON s.codservico=ps.codservico"
                           'sql = sql + " inner join orcamento o ON o.datai0=ps.anomes" 
                           'sql = sql + " inner join unidademedida um ON s.codunidademedida=um.codunidademedida"
                           'sql = sql + " where o.codorcamento="+ codorcamento +" and s.CodServicoSiiS like '"+ cs +"%' and (s.Descricao like '%"+ ds +"%' or s.DescrSiiS like '%"+ ds +"%') and ps.imprimir=1"
                           'sql = sql + " and not s.codservico  IN (select codservico from FrenteServico where CodOrcamento="+ codorcamento +" and codfrente like '"+ cf +"%')"
                           'sql = sql + " order by s.CodServicoSiiS" 
                           
                           
                           sql = "select CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codSPO, s.DescrSiiS, s.DescrCompleta as descricao, um.nome as unid, ps.precounitario"
                           sql = sql + " from banco.dbo.servicos s"
                           sql = sql + " inner join banco.dbo.precoservico ps ON s.codservico=ps.codservico"
                           sql = sql + " inner join orcamento o ON o.datai0=ps.anomes"
                           sql = sql + " inner join banco.dbo.unidademedida um ON s.codunidademedida=um.codunidademedida"
                           sql = sql + " where o.codorcamento="+ codorcamento +" and (s.DescrCompleta like '%"+ ds +"%' or s.DescrSiiS like '%"+ ds +"%') and ps.imprimir=1"
                           
                           if cs<>"" then
                                sql = sql + " and s.codservico = "+ cs +"-100000000"
                           end if
                           
                           sql = sql + " and not s.codservico  IN (select codservico from FrenteServico where CodOrcamento="+ codorcamento +" and codfrente like '"+ cf +"%')"
                           sql = sql + " order by s.DescrCompleta"
                             '' response.write(sql)
                           set objPS = Conn.Execute(sql)
               
                           while not objPS.EOF
                   %>
                                  
                           <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;cursor: hand;" tipo="PS">
                                <td width="15%" align="center" codservcomp="<%=objPS("codSPO")%>">
                                       <%=objPS("codservico")%>
                                </td>
                                <td width="50%" title="<%=objPS("Descricao")%>" onclick="javascript:document.getElementById('is_<%=objPS("codSPO")%>').checked=true;">
                                       <%=objPS("descricao")%>
                                </td>
                                <td width="10%" align="center">
                                       <%=objPS("unid")%>
                                </td>
                                <td width="15%" align="right">
                                       <%=objPS("precounitario")%>
                                </td>
                                <td width="10%" align="center">
                                       <input type="checkbox" style="zoom: 1.5;" name="<%=objPS("codSPO")%>" id="is_<%=objPS("codSPO")%>">
                                </td>
                                                  
                           </tr>
                                  
                   <%  
                           objPS.MoveNext
                           wend
                          
                           objPS.close
                           set objPS = nothing  
                           
                       end if                            
                   %>
                                      
                </table>
                
          </div>
          
          <table width="100%" height="40px" border="0" style="background-color:#eee;">
                  <tr>
                      <td align="right">
                          <button type="button" class="btn btn-secondary btn-sm" style="height: 30px;" onclick="javascript:InsereServDIRETO2('<% =codfrente%>','<%=codorcamento%>');">Inserir itens selecionados</button>
                          &nbsp;
                      </td>
                  </tr>
          </table> 

      
                        
                        
                        
        
                  