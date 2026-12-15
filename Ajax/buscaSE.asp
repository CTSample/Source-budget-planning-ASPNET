<!--#include virtual="spohana/include/DBConnect.inc"-->

<%
'Traz a acentuação corretamente.
Response.Charset="ISO-8859-1"        

Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000  

codorcamento = request("codorcamento")
tipo = request("tipo")
filtro = request("filtro")
codgrupo = request("codgrupo") 

'Verifica se veio da tela de cadastro de serviços especiais ou da planilha
if codorcamento > 0 then
    if tipo = "pesq" then
        'sql = "select CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, u.nome as unid" 
        'sql = sql & " from banco.dbo.servicos s" 
        'sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        'sql = sql & " full outer join PrecoServicoEspecial p ON p.CodServico=s.CodServico and p.CodOrcamento=" & codorcamento
        'sql = sql & " where s.status=2 and s.tipo_BE='2' and (p.CodServico is null or s.CodServico is null) and s.descrCompleta like '%" & filtro & "%'"
        'sql = sql & " order by s.descrCompleta"
        
        sql = "select g.CodGrupo, g.DescrCompleta as Grupo, sg.CodSubGrupo, sg.DescrCompleta as Subgrupo, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, s.DescrSiiS, u.nome as unid"
        sql = sql & " from banco.dbo.servicos s"
        sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        sql = sql & " full outer join PrecoServicoEspecial p ON p.CodServico=s.CodServico and p.CodOrcamento=" & codorcamento
        sql = sql & " inner join banco.dbo.Servicos_SubGrupo sg ON s.CodSubGrupo=sg.CodSubGrupo"
        sql = sql & " inner join banco.dbo.Servicos_Grupo g ON g.CodGrupo=sg.CodGrupo"
        sql = sql & " where g.ativo=1 and s.status=2 and s.tipo_BE='2' and (p.CodServico is null or s.CodServico is null) and s.descrCompleta like '%" & filtro & "%'"
        sql = sql & " order by g.DescrCompleta, sg.DescrCompleta, s.descrCompleta"
        
    elseif tipo = "SG" then
        'sql = "select CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, u.nome as unid" 
        'sql = sql & " from banco.dbo.servicos s" 
        'sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        'sql = sql & " full outer join PrecoServicoEspecial p ON p.CodServico=s.CodServico and p.CodOrcamento=" & codorcamento
        'sql = sql & " where s.status=2 and s.tipo_BE='2' and (p.CodServico is null or s.CodServico is null) and s.codsubgrupo=" & filtro
        'sql = sql & " order by s.descrCompleta"
        
        sql = "select g.CodGrupo, g.DescrCompleta as Grupo, sg.CodSubGrupo, sg.DescrCompleta as Subgrupo, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, s.DescrSiiS, u.nome as unid" 
        sql = sql & " from banco.dbo.servicos s" 
        sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        sql = sql & " full outer join PrecoServicoEspecial p ON p.CodServico=s.CodServico and p.CodOrcamento=" & codorcamento
        sql = sql & " inner join banco.dbo.Servicos_SubGrupo sg ON s.CodSubGrupo=sg.CodSubGrupo"
        sql = sql & " inner join banco.dbo.Servicos_Grupo g ON g.CodGrupo=sg.CodGrupo"
        sql = sql & " where s.status=2 and s.tipo_BE='2' and (p.CodServico is null or s.CodServico is null) and s.codsubgrupo=" & filtro
        sql = sql & " order by g.DescrCompleta, sg.DescrCompleta, s.descrCompleta"
        
    elseif tipo = "listaG" then  'Lista dos Grupos
        sql = "select CodGrupo, DescrCompleta from banco.dbo.Servicos_Grupo where ativo=1 order by descrCompleta" 
    elseif tipo = "listaSG" then  'Lista dos subgrupos
        sql = "select CodGrupo, CodSubGrupo, DescrCompleta from banco.dbo.Servicos_SubGrupo where AtivoSPO=1 and codgrupo=" & filtro & " order by descrCompleta"
    end if
else
    if tipo = "pesq" then
        'sql = "select CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, u.nome as unid" 
        'sql = sql & " from banco.dbo.servicos s" 
        'sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        'sql = sql & " where s.status=2 and s.tipo_BE='2' and s.descrCompleta like '%" & filtro & "%'"
        'sql = sql & " order by s.descrCompleta"
        
        sql = "select g.CodGrupo, g.DescrCompleta as Grupo, sg.CodSubGrupo, sg.DescrCompleta as Subgrupo, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, s.DescrSiiS, u.nome as unid"
        sql = sql & " from banco.dbo.servicos s"
        sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        sql = sql & " inner join banco.dbo.Servicos_SubGrupo sg ON s.CodSubGrupo=sg.CodSubGrupo"
        sql = sql & " inner join banco.dbo.Servicos_Grupo g ON g.CodGrupo=sg.CodGrupo"
            
        if Session("codUN") = 3668 then 'Liberado só para EPC
            sql = sql & " where s.status=2 and s.tipo_BE='2' and s.descrCompleta like '%" & filtro & "%'"
        else
            sql = sql & " where g.ativo=1 and s.status=2 and s.tipo_BE='2' and s.descrCompleta like '%" & filtro & "%'"
        end if
            
        sql = sql & " order by g.DescrCompleta, sg.DescrCompleta, s.descrCompleta"
        
    elseif tipo = "SG" then
        'sql = "select CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, u.nome as unid" 
        'sql = sql & " from banco.dbo.servicos s" 
        'sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        'sql = sql & " where s.status=2 and s.tipo_BE='2' and s.codsubgrupo=" & filtro
        'sql = sql & " order by s.descrCompleta"
        
        sql = "select g.CodGrupo, g.DescrCompleta as Grupo, sg.CodSubGrupo, sg.DescrCompleta as Subgrupo, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codserv, s.descrCompleta, s.DescrSiiS, u.nome as unid" 
        sql = sql & " from banco.dbo.servicos s" 
        sql = sql & " inner join banco.dbo.unidademedida u ON s.codunidademedida=u.codunidademedida"
        sql = sql & " inner join banco.dbo.Servicos_SubGrupo sg ON s.CodSubGrupo=sg.CodSubGrupo"
        sql = sql & " inner join banco.dbo.Servicos_Grupo g ON g.CodGrupo=sg.CodGrupo"
        sql = sql & " where s.status=2 and s.tipo_BE='2' and s.codsubgrupo=" & filtro
        sql = sql & " order by g.DescrCompleta, sg.DescrCompleta, s.descrCompleta"
        
    elseif tipo = "listaG" then  'Lista dos Grupos
        if Session("codUN") = 3668 then 'Liberado só para EPC
            sql = "select CodGrupo, DescrCompleta from banco.dbo.Servicos_Grupo order by descrCompleta" 
        else
            sql = "select CodGrupo, DescrCompleta from banco.dbo.Servicos_Grupo where ativo=1 order by descrCompleta"
        end if
    elseif tipo = "listaSG" then  'Lista dos subgrupos
        sql = "select CodGrupo, CodSubGrupo, DescrCompleta from banco.dbo.Servicos_SubGrupo where AtivoSPO=1 and codgrupo=" & filtro & " order by descrCompleta"
    end if
end if

'response.write(sql)

set rs = Conn.Execute(sql)
                            
%>


<!--Título do quadro-------------------------------------->
      <table width="100%" border="0"> 
            <tr style="background-color:#eee;font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:15px;">
                            
                  <%if codorcamento > 0 then
                    tit = "Inclusão de"  
                  else
                    tit = "" 
                  end if%>
                                       
                  <% if tipo = "listaG" then %>  
                    <td>&nbsp;<b><%=tit%> Serviços Especiais - Pesquise ou selecione um grupo</b></td> 
                  <% elseif tipo = "listaSG" then %>  
                    <td>&nbsp;<b><%=tit%> Serviços Especiais - Pesquise ou selecione um subgrupo</b> &nbsp; <button type="button" class="btn btn-secondary btn-sm" onclick="preencheComboSE(<%=Codorcamento%>,'listaG','','');"><<</button></td>
                  <% elseif tipo = "SG" then %>
                    <td>&nbsp;<b><%=tit%> Serviços Especiais</b> &nbsp; <button type="button" class="btn btn-secondary btn-sm" onclick="preencheComboSE(<%=Codorcamento%>,'listaSG',<%=codgrupo%>,'');"><<</button></td>
                  <% else %>
                    <td>&nbsp;<b><%=tit%> Serviços Especiais</b> &nbsp; <button type="button" class="btn btn-secondary btn-sm" onclick="preencheComboSE(<%=Codorcamento%>,'listaG','','');"><<</button></td>
                  <% end if %>
                        
                        <% tamLista="175" %>
                        
                  <td align="right">
                      <button type="button" class="btn btn-danger" onclick="javascript:pdivBuscaSE(null,false);">
                            X
                      </button>&nbsp;
                  </td>
            </tr>
      </table>
      
      
      <% if tipo = "listaG" then %>
          
          <div style="height: 33px;border-top: #000 2px solid;border-bottom: #000 2px solid;">
         
              &nbsp; <b>Descrição</b> &nbsp; <input type="text" size="50" id="filtroSG" style="font-size: 12px;" placeholder="Digite uma parte da descrição">
              <button type="button" class="btn btn-secondary btn-sm" onclick="preencheComboSE(<%=Codorcamento%>,'pesq',document.getElementById('filtroSG').value),''">Filtrar</button>
          
          </div>
          
          <div style="height: 260px;overflow: auto;">
              <table style="margin: 5px 10px 5px 10px;width: 96.5%;" border="0" class="table table-sm table-borderless table-hover">
                    <%
                    while not rs.EOF
                    %>
                        <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:11px;background-color: #00EFFA;" onclick="preencheComboSE(<%=Codorcamento%>,'listaSG',<%=rs("codgrupo")%>,'');">
                            <td width="100%" style="cursor: hand;"><%=rs("descrCompleta")%></td>
                        </tr>    
                    <%
                    rs.MoveNext
                    wend
        
        
                    rs.close
                    set rs = nothing 
                    Conn.close
                    set Conn = nothing 
                    %>
              </table>
          </div>
          
          
      <% elseif tipo = "listaSG" then %>
          
          <div style="height: 33px;border-top: #000 2px solid;border-bottom: #000 2px solid;">
         
              &nbsp; <b>Descrição</b> &nbsp; <input type="text" size="50" id="filtroSG" style="font-size: 12px;" placeholder="Digite uma parte da descrição">
              <button type="button" class="btn btn-secondary btn-sm" onclick="preencheComboSE(<%=Codorcamento%>,'pesq',document.getElementById('filtroSG').value,'');">Filtrar</button>
          
          </div>
          
          <div style="height: 260px;overflow: auto;">
              <table style="margin: 5px 10px 5px 10px;width: 96.5%;" border="0" class="table table-sm table-borderless table-hover">
                    <%
                    while not rs.EOF
                    %>
                        <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:11px;background-color: #CAEFFA;" onclick="preencheComboSE(<%=Codorcamento%>,'SG',<%=rs("codsubgrupo")%>,<%=rs("codgrupo")%>);">
                            <td width="100%" style="cursor: hand;"><%=rs("descrCompleta")%></td>
                        </tr>    
                    <%
                    rs.MoveNext
                    wend
        
        
                    rs.close
                    set rs = nothing 
                    Conn.close
                    set Conn = nothing 
                    %>
              </table>
          </div>
          
          
      <% else %>


          <div style="height: 290px;overflow: auto;border-top: #000 2px solid;">  
              <table style="margin: 5px 10px 5px 10px;width: 96.5%;" border="0" class="table table-sm table-borderless table-hover">
                    <%
                    grupo = ""
                    subgrupo = ""
                    
                    while not rs.EOF 
                    
                        if rs("grupo") <> grupo then
                        
                        
                            %>
                            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:11px;background-color: #00EFFA;">
                                <td colspan="4"><%=rs("grupo")%></td>
                            </tr>
                            <%
                        
                            grupo = rs("grupo")
                        end if
                        
                        if rs("subgrupo") <> subgrupo then
                        
                        
                            %>
                            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:11px;background-color: #CAEFFA;">
                                <td colspan="4"><%=rs("subgrupo")%></td>
                            </tr>
                            <%
                        
                            subgrupo = rs("subgrupo")
                        end if
                                               
                    %>
                        <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:11px;cursor: hand;border-bottom: #000 1px solid;" <%if codorcamento > 0 then%> onclick="window.location = 'Ajax/plan_importSE_sql.asp?codservico=<%=rs("codserv")%>&codorcamento=<%=codorcamento%>'" <%end if%> >
                            <!--------
                            <td width="15%"><a href="Ajax/plan_importSE_sql.asp?codservico=<%=rs("codserv")%>&codorcamento=<%=codorcamento%>"><%=rs("codservico")%></a></td>
                            ---------->
                            <td width="13%" align="center" style="border-right: #000 1px solid;"><%=rs("codservico")%></a></td>
                            <td width="30%" style="border-right: #000 1px solid;"><%=rs("DescrSiiS")%></td>
                            <td width="50%" style="border-right: #000 1px solid;"><%=rs("descrCompleta")%></td>
                            <td width="7%" align="center"><%=rs("unid")%></td>
                        </tr>    
                    <%
                    rs.MoveNext
                    wend
        
        
                    rs.close
                    set rs = nothing 
                    Conn.close
                    set Conn = nothing 
                    %>
              </table>
          </div>
      <% end if %>
      
      
<!--Título do quadro-FIM------------------------------------->