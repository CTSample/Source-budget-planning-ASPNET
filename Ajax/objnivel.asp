<!--#include virtual="spohana/include/DBConnect.inc"-->


<%
'Traz a acentuação corretamente.
Response.Charset="ISO-8859-1"        

Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000                                                                                                     

codservico = request("codservico")
nivel = request("nivel")  
i0 = request("i0")
linha = request("linha")
codorcamento = request("codorcamento")
codfrente = request("codfrente")
tipo = request("tipo")
GM = request("GM")
LC116 = request("LC116")
NBS = request("NBS")
'filtro = replace(request("filtro")," ",",")
filtro = request("filtro")
filtroD = request("filtroD")
ComRodape = True
%>  

<script>
function marcardesmarcar(obj){
    
    $(".marcar").each(
        function() {
            $(this).prop("checked", obj.checked);
        }
    );
    
}
</script>


      <!--Título do quadro-------------------------------------->
      <table width="100%" border="0" style="background-color:#eee;"> 
            <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000;font-size:15px;">
            
                  <%if nivel = "G" then%>
                        <td>
                            <table width="100%" border="0"> 
                                <tr>
                                    <td colspan="2">
                                        &nbsp;<b>Inclusão de Grupo</b> <br>
                                    </td> 
                                </tr>
                                <tr>
                                    <td width="67%" align="left">
                                        <input type="Text" id="NomeSubFrenteEspecial" name="NomeSubFrenteEspecial" size="40" maxlength="40">&nbsp;    
                                    </td>
                                    <td width="33%" align="left">
                                        <button type="button" class="btn btn-secondary btn-sm"  onclick="javascript:PDiv(false);IncluirEspecial('',<%="'" & codfrente & "'"%>,<%=codorcamento%>,<%=session("codun")%>,<%=linha%>,<%="'" + nivel + "'"%>,document.getElementById('NomeSubFrenteEspecial').value,'GE','<%=GM%>');">Inserir Grupo Especial</button>
                                    </td>
                                </tr>
                            </table>
                        </td>
                        
                        <% tamLista="175" %>
                        
                  <%elseif nivel = "SG" then%>
                      <td>
                          <table width="100%" border="0"> 
                                <tr>
                                    <td colspan="2">
                                        &nbsp;<b>Inclusão de Subgrupo</b> <br>
                                    </td> 
                                </tr>
                                <!--Retirado em 19/11/25 - S4Hana----------------->
                                <tr>
                                    <td width="67%" align="left">
                                        <input type="Text" id="NomeSubGrupoEspecial" name="NomeSubGrupoEspecial" size="40" maxlength="40">&nbsp;    
                                    </td>
                                    <td width="33%" align="left">
                                        <button type="button" class="btn btn-secondary btn-sm" style="height: 30px;" onclick="javascript:PDiv(false);IncluirEspecial('',<%="'" & codfrente & "'"%>,<%=codorcamento%>,<%=session("codun")%>,<%=linha%>,<%="'" + nivel + "'"%>,document.getElementById('NomeSubGrupoEspecial').value,'SGE','<%=GM%>');">Inserir Subgrupo Especial</button>
                                    </td>
                                </tr>
                                
                            </table>
                      </td>
                      
                      <% tamLista="175" %>
                      
                  <%elseif nivel = "S" then%>
                        
                        <% 'if ((nivel = "S") and (tipo = "B") and (left(codservico,1) = "S")) then %>
                        <% if ((nivel = "S") and (tipo = "B") and (codservico = "")) then %>
                              <td>
                                  Selecione um subgrupo para selecionar os serviços
                              </td>
                              <% 
                                  tamLista="222"
                                  ComRodape=False 
                              %>
                        <% else %>
                              <td>
                                  &nbsp;<b>Inclusão de Serviço</b>
                                  <%'=codservico%>
                              </td>
                              <% tamLista="195" %>
                        <% end if %>
                        
                  <%end if%>
                                              
                  <td align="right">
                      <button type="button" class="btn btn-danger" onclick="javascript:PDiv(false);">
                            X
                      </button>&nbsp;
                  </td>
            </tr>
      </table>
      <!--Título do quadro-FIM------------------------------------->
      
      <%
        'if nivel="S" and tipo="E" then
        if nivel="S" and ((codservico="00000000") or (tipo="E")) then
      %>   <!--Pesquisa de serviços especiais----------------------->
          <div style="height: 33px;border-top: #000 2px solid;">
              <!----------
              &nbsp; <input type="text" size="50" id="filtroServs" style="font-size: 12px;" placeholder="Números de preços, separados por vírgulas ou espaços">
              
              &nbsp; <b>N. Preço</b> &nbsp;&nbsp;&nbsp; <input type="text" size="50" id="filtroServs" style="font-size: 12px;" placeholder="Digite o início dos Números de preços">
                                                                                                                                       
              <button type="button" class="btn btn-secondary btn-sm" onclick="preenchecombonivel('<%=codservico%>','<%=nivel%>',<%=i0%>,<%=linha%>,<%=codorcamento%>,'<%=codfrente%>','<%=tipo%>',document.getElementById('filtroServs').value, document.getElementById('filtroServsD').value,null,<%="'" & LC116 & "' " %>,<%="'" & NBS & "' " %>);">Filtrar</button> 
              ------------>
              
              
              &nbsp; <b>Descrição</b> &nbsp; <input type="text" size="50" id="filtroServsD" style="font-size: 12px;" placeholder="Digite uma parte da descrição">
              
              <button type="button" class="btn btn-secondary btn-sm" onclick="preenchecombonivel('<%=codservico%>','<%=nivel%>',<%=i0%>,<%=linha%>,<%=codorcamento%>,'<%=codfrente%>','<%=tipo%>','', document.getElementById('filtroServsD').value,null,<%="'" & LC116 & "' " %>,<%="'" & NBS & "' " %>);">Filtrar</button>
              
              &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
              
              <button type="button" class="btn btn-secondary btn-sm" onclick="preenchecombonivel('<%=codservico%>','<%=nivel%>',<%=i0%>,<%=linha%>,<%=codorcamento%>,'<%=codfrente%>','<%=tipo%>','todos','',null,<%="'" & LC116 & "' " %>,<%="'" & NBS & "' " %>);">10 primeiros</button>
              
              <!----------
              <input type="checkbox" class="marcar" id="idmestre" style="zoom: 1.5;" onchange="javascript: marcardesmarcar(this);">
              ------------>
          </div> 
      <%end if%>
      
                    
      <% if nivel = "S" then %> 
          <%if tipo="E" then%>     
              <div name="x" style="overflow: auto;height: 222px;border-top: #000 2px solid;<% if ComRodape then response.write("border-bottom: #000 2px solid;") end if%>">  
          <%else%>
                <%if codservico="00000000" then%>
                    <div name="x" style="overflow: auto;height: 222px;border-top: #000 2px solid;<% if ComRodape then response.write("border-bottom: #000 2px solid;") end if%>">
                <%else%>
                    <div name="x" style="overflow: auto;height: 257px;border-top: #000 2px solid;<% if ComRodape then response.write("border-bottom: #000 2px solid;") end if%>">
                <%end if%>    
          <%end if%>
      <% elseif nivel = "G" then %>  
          <div name="x" style="overflow: auto;height: 231px;border-top: #000 2px solid;<% if ComRodape then response.write("border-bottom: #000 2px solid;")%>">
      <% else %>  
          <div name="x" style="overflow: auto;height: 230px;border-top: #000 2px solid;<% if ComRodape then response.write("border-bottom: #000 2px solid;") end if%>">
      <% end if %> 
      
            <table width="100%" id="servs" class="table table-sm table-borderless table-hover">     
                        <%
                        'GRUPO
                        if nivel = "G" then
                          '**** 24/03/17 Coloquei o descritivo comum ****sql = "select codservico, DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico where codservico like '%0000' and status=2 and (not codservico in (select codservico from orcamentofrente where not codservico is null and codorcamento="& codorcamento &" and codfrente like '"& CInt(left(codfrente,2)) &"%')) order by DescrSiiS"
                          '**** 07/11/19 A consulta estava misturando frente 01 com 11,12... ****sql = "select codservico, nome as DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico where codservico like '%0000' and status=2 and (not codservico in (select codservico from orcamentofrente where not codservico is null and codorcamento="& codorcamento &" and codfrente like '"& CInt(left(codfrente,2)) &"%')) order by DescrSiiS"
                          '**** 21/03/26 Alterei para pegar os grupos de serviços do Sisma ***** sql = "select codservico, nome as DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico where codservico like '%0000' and status=2 and (not codservico in (select codservico from orcamentofrente where not codservico is null and codorcamento="& codorcamento &" and REPLICATE('0',8-LEN(codfrente)) + LTRIM(STR(codfrente,8,0)) like '"& left(codfrente,2) &"%')) order by DescrSiiS"
                          
                          sql = "select CodGrupo as codservico, DescrCompleta as DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario" 
                          sql = sql + " from Banco.dbo.Servicos_Grupo"
                          sql = sql + " where ativo=1 and"         
                          sql = sql + " (not CodGrupo in (select CodGrupo from orcamentofrente where not CodGrupo is null and" 
                          sql = sql + " codorcamento="& codorcamento &" and REPLICATE('0',8-LEN(codfrente)) + LTRIM(STR(codfrente,8,0)) like '"& left(codfrente,2) &"%'))" 
                          sql = sql + " order by DescrCompleta"
                          
                          
                        'SUBGRUPO
                        elseif nivel = "SG" then
                          'Campo origem - N são os já existentes no SPO, O são os outros criados em função dos "Grupos de Mercadorias" do SiiS
                          'x = CInt(032767)
                          
                          '**** 23/03/17 *** Tirei o "SiiSSubGrupo" que foi substituído pelo "SiiSGrpMercad"
                          'sql = "(select 'N' as origem, s.codservico, s.DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico s, SiiSSubGrupo subSiiS where (s.codservico = subSiiS.codsubgrupo) and (s.status=2) and (s.codservico like '" & left(codservico,2) & "%00') and (not s.codservico like '" & left(codservico,2) & "%0000') and (not s.codservico in (select codservico from orcamentofrente where codorcamento="& codorcamento &" and codfrente like '"& CINT(left(codfrente,2)) & Mid(codfrente,3,2) &"%' and not CodServico is null)))"
                          'sql = sql & " UNION (select 'O' as origem, s.codservico, s.DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico s, SiiSSubGrupo subSiiS where (s.codservico = subSiiS.codsubgrupo) and (s.codservico like 'S%') and (not s.codservico in (select codservico from orcamentofrente where codorcamento="& codorcamento &" and codfrente like '"& CINT(left(codfrente,2)) & Mid(codfrente,3,2) &"%' and not CodServico is null)))"
                          
                          '**** 24/03/17 Coloquei o descritivo comum ****sql = "(select 'N' as origem, s.codservico, s.DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico s where (s.status=2) and (s.codservico like '" & left(codservico,2) & "%00') and (not s.codservico like '" & left(codservico,2) & "%0000') and (not s.codservico in (select codservico from orcamentofrente where codorcamento="& codorcamento &" and codfrente like '"& CINT(left(codfrente,2)) & Mid(codfrente,3,2) &"%' and not CodServico is null)))"
                          
                          '**** 21/03/26 Alterei para pegar os grupos de serviços do Sisma *****
                          'sql = "(select 'N' as origem, s.codservico, s.descricao as DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico s where (s.status=2) and (s.imprimir=1) and (s.codservico like '" & left(codservico,2) & "%00') and (not s.codservico like '" & left(codservico,2) & "%0000') and (not s.codservico in (select codservico from orcamentofrente where codorcamento="& codorcamento &" and codfrente like '"& CINT(left(codfrente,2)) & Mid(codfrente,3,2) &"%' and not CodServico is null)))"
                          'sql = sql & " UNION (select 'O' as origem, s.codservico, s.descricao as DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario from servico s where (s.codservico like 'S%') and (not s.codservico in (select codservico from orcamentofrente where codorcamento="& codorcamento &" and codfrente like '"& CINT(left(codfrente,2)) & Mid(codfrente,3,2) &"%' and not CodServico is null)))"
                          
                          if ((codservico="00000000") or (codservico="")) then
                              sql = "select 'N' as origem, CodSubGrupo as codservico, DescrCompleta as DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario" 
                              sql = sql & " from Banco.dbo.Servicos_SubGrupo where (ativospo=1) and "  
                              sql = sql + " (not CodSubGrupo in (select CodGrupo from orcamentofrente where not CodGrupo is null and not codfrente like '%0000' and" 
                              sql = sql + " codorcamento="& codorcamento &" and REPLICATE('0',8-LEN(codfrente)) + LTRIM(STR(codfrente,8,0)) like '"& left(codfrente,4) &"%'))" 
                              sql = sql + " order by DescrCompleta"
                          else
                              sql = "select 'N' as origem, CodSubGrupo as codservico, DescrCompleta as DescrSiiS, '&nbsp;' as unid, '&nbsp;' as precounitario" 
                              sql = sql & " from Banco.dbo.Servicos_SubGrupo where (ativospo=1) and (CodGrupo = "& codservico &") and "  
                              sql = sql + " (not CodSubGrupo in (select CodGrupo from orcamentofrente where not CodGrupo is null and not codfrente like '%0000' and" 
                              sql = sql + " codorcamento="& codorcamento &" and REPLICATE('0',8-LEN(codfrente)) + LTRIM(STR(codfrente,8,0)) like '"& left(codfrente,4) &"%'))" 
                              sql = sql + " order by DescrCompleta"
                          end if
                          
                          
                          'response.write(sql)
                        'SERVIÇO
                        elseif nivel = "S" then
                                'SERVIÇO DE BANCO
                                if tipo = "B" then
                                        'SUBGRUPO ESPECIAL
                                        if ((codservico <> "00000000") and (codservico <> "")) then                       
                                            sql = "select todos.codservico, todos.codServicoX, DescrSiiS,descricao,unid, precounitario from ("
                                            sql = sql & " select CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codServicoX, s.DescrSiiS, s.DescrCompleta as descricao, um.nome as unid, ps.precounitario"
                                            sql = sql & " from Banco.dbo.Servicos s, unidademedida um, Banco.dbo.precoservico ps"
                                            sql = sql & " where (s.Status=2 and s.Tipo_BE='1' and s.Imprimir=1) and (ps.anomes="& i0 &") and (ps.imprimir=1) and (s.codservico=ps.codservico) and (s.codunidademedida=um.codunidademedida) and" 
                                            sql = sql & " (s.CodSubGrupo="& codservico &")"
                                            sql = sql & " ) todos FULL OUTER JOIN (select codservicoNovo from frenteservico where codorcamento="& codorcamento
                                            sql = sql & " and codfrente="& codfrente & ") fs ON todos.codServicoX=fs.codservicoNovo"
                                            sql = sql & " where fs.codservicoNovo IS NULL or todos.codServicoX IS NULL"
                                            sql = sql & " order by todos.descricao"
                                        else
                                            sql = "select '' as codservico, '' as codServicoX, '' as DescrSiiS, '' as descricao, '' as unid, '' as precounitario"
                                            
                                            if ((filtro = "todos") and (filtroD = "")) then
                                                sql = "select todos.codservico, todos.codServicoX, DescrSiiS,descricao,unid, precounitario from ("
                                                sql = sql & " select top 10 CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codServicoX, s.DescrSiiS, s.DescrCompleta as descricao, um.nome as unid, ps.precounitario"
                                                sql = sql & " from Banco.dbo.Servicos s, unidademedida um, Banco.dbo.precoservico ps"
                                                sql = sql & " where (s.Status=2 and s.Tipo_BE='1'and s.Imprimir=1) and (ps.anomes="& i0 &") and (ps.imprimir=1) and (s.codservico=ps.codservico) and (s.codunidademedida=um.codunidademedida)" 
                                                sql = sql & " ) todos FULL OUTER JOIN (select codservicoNovo from frenteservico where codorcamento="& codorcamento
                                                sql = sql & " and codfrente="& codfrente & ") fs ON todos.codServicoX=fs.codservicoNovo"
                                                sql = sql & " where fs.codservicoNovo IS NULL or todos.codServicoX IS NULL"
                                                sql = sql & " order by todos.descricao"
                                            elseif  filtroD <> "" then
                                                sql = "select todos.codservico, todos.codServicoX, DescrSiiS,descricao,unid, precounitario from ("
                                                sql = sql & " select top 10 CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservico as codServicoX, s.DescrSiiS, s.DescrCompleta as descricao, um.nome as unid, ps.precounitario"
                                                sql = sql & " from Banco.dbo.Servicos s, unidademedida um, Banco.dbo.precoservico ps"
                                                sql = sql & " where (s.Status=2 and s.Tipo_BE='1' and s.Imprimir=1) and (ps.anomes="& i0 &") and (ps.imprimir=1) and" 
                                                sql = sql & " (s.codservico=ps.codservico) and (s.codunidademedida=um.codunidademedida) and s.DescrCompleta like '%"& filtroD &"%'"
                                                sql = sql & " ) todos FULL OUTER JOIN (select codservicoNovo from frenteservico where codorcamento="& codorcamento
                                                sql = sql & " and codfrente="& codfrente & ") fs ON todos.codServicoX=fs.codservicoNovo"
                                                sql = sql & " where fs.codservicoNovo IS NULL or todos.codServicoX IS NULL"
                                                sql = sql & " order by todos.descricao"
                                            end if 
                                        end if
                                else    
                                        'SERVIÇO ESPECIAL
                                        'sql = "select s.codservicoespecial as codservico, s.nome as DescrSiiS, um.nome as unid, s.precounitario from servicoespecial s, unidademedida um where (s.codorcamento="& codorcamento &") and (s.codunidademedida=um.codunidademedida) and (not s.codservicoespecial in (select codservico from frenteservico where codorcamento="& codorcamento &" and codfrente="& codfrente &")) order by s.codservicoespecial"
                                        'sql = "select s.codservicoespecial as codservico, s.nome as DescrSiiS, um.nome as unid, s.precounitario from servicoespecial s, unidademedida um where (s.codorcamento="& codorcamento &") and (s.codunidademedida=um.codunidademedida) and (s.codservicoespecial in (350102,421862)) and (not s.codservicoespecial in (select codservico from frenteservico where codorcamento="& codorcamento &" and codfrente="& codfrente &")) order by s.codservicoespecial"
                                        'sql = "select codservicoespecial from servicoespecial where codorcamento=0"
                                        
                                        if ((filtro = "nada") and (filtroD = "")) then
                                            sql = "select codservicoespecial from servicoespecial where codorcamento=0"
                                        elseif ((filtro = "todos") and (filtroD = "")) then
                                            'sql = "select s.codservicoespecial as codservico, s.nome as DescrSiiS, um.nome as unid, s.precounitario from servicoespecial s, unidademedida um where (s.codorcamento="& codorcamento &") and (s.codunidademedida=um.codunidademedida) and (not s.codservicoespecial in (select codservico from frenteservico where codorcamento="& codorcamento &" and codfrente="& codfrente &")) order by s.codservicoespecial"
                                            sql = "select CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.DescrCompleta as DescrSiiS, un.nome as unid, p.precounitario" 
                                            sql = sql & " from banco.dbo.Servicos s"
                                            sql = sql & " inner join precoServicoEspecial p ON s.CodServico=p.codservico"
                                            sql = sql & " inner join banco.dbo.unidademedida un  ON s.CodUnidadeMedida=un.CodUnidadeMedida"
                                            sql = sql & " where (s.Status=2 and s.Tipo_BE='2' and p.codorcamento="& codorcamento &") and (not s.codservico in" 
                                            sql = sql & " (select codservicoNovo from frenteservico where codorcamento="& codorcamento &" and codfrente="& codfrente &")) order by s.codservico"

                                        else
                                            'sql = "select s.codservicoespecial as codservico, s.nome as DescrSiiS, um.nome as unid, s.precounitario from servicoespecial s, unidademedida um where (s.codorcamento="& codorcamento &") and (s.codunidademedida=um.codunidademedida) and (s.codservicoespecial in ("& filtro &")) and (not s.codservicoespecial in (select codservico from frenteservico where codorcamento="& codorcamento &" and codfrente="& codfrente &")) order by s.codservicoespecial"
                                            'sql = "select s.codservicoespecial as codservico, s.nome as DescrSiiS, um.nome as unid, s.precounitario from servicoespecial s, unidademedida um where (s.codorcamento="& codorcamento &") and (s.codunidademedida=um.codunidademedida) and (s.codservicoespecial like '"& filtro &"%' ) and (s.nome like '%"& filtroD &"%') and (not s.codservicoespecial in (select codservico from frenteservico where codorcamento="& codorcamento &" and codfrente="& codfrente &")) order by s.codservicoespecial"
                                            sql = "select CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.DescrCompleta as DescrSiiS, un.nome as unid, p.precounitario" 
                                            sql = sql & " from banco.dbo.Servicos s"
                                            sql = sql & " inner join precoServicoEspecial p ON s.CodServico=p.codservico"
                                            sql = sql & " inner join banco.dbo.unidademedida un  ON s.CodUnidadeMedida=un.CodUnidadeMedida"
                                            sql = sql & " where (s.Status=2 and s.Tipo_BE='2' and p.codorcamento="& codorcamento &") and (s.DescrCompleta like '%"& filtroD &"%') and (not s.codservico in" 
                                            sql = sql & " (select codservicoNovo from frenteservico where codorcamento="& codorcamento &" and codfrente="& codfrente &")) order by s.codservico"
                                        end if
                                end if
                        end if
                        
                             
                            
                            set objRSacesso = Conn.Execute(sql)
                            
                            while not objRSacesso.EOF
                        %>
                  
                      <%  'Serviço, banco e grupo/subgrupo especial    if codservico = null then
                          if ((nivel = "S") and (tipo = "B") and (codservico = "")) then 
                      %>
                        
                          <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px" tipo="S">
                              <td width="79%" 
                              
                              <%
                                  if Right(objRSacesso("codservico"),4) = "0000" then
                                    %>  bgcolor="#00EFFA"  <%
                                  else
                                    %>  bgcolor="#CAEFFA" style="cursor: hand;"  <%
                                  end if
                              %>
                              
                              <% if Right(objRSacesso("codservico"),4) <> "0000" then %>
                                      onclick="javascript:preenchecombonivel('<%=objRSacesso("codservico")%>','<%=nivel%>',<%=i0%>,<%=linha%>,<%=codorcamento%>,'<%=codfrente%>','B',null);"
                              <% end if %>
                              
                              >    
                              
                              <%=objRSacesso("Descricao")%></td>
                          </tr>
                          
                      <% elseif ((nivel = "S") and (tipo = "B")) then %>
                          
                          <% if ((not IsNull(objRSacesso("codservico"))) and (objRSacesso("codservico") <> "")) then%>   
                              <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;" tipo="S">
                              <td width="12%" align="center" codservcomp="<%=objRSacesso("codservico")%>" unm="<%=objRSacesso("unid")%>"><%=objRSacesso("codservico")%></td>
                              <td width="60%" title="<%=objRSacesso("descricao")%>" style="cursor: hand;" onclick="javascript:document.getElementById('is_<%=objRSacesso("codservico")%>').checked=true; PDiv(false);insereServs(<%="'" & codfrente & "'"%>,<%=codorcamento%>,<%=session("codun")%>,<%=linha%>,<%="'" + tipo + "'"%>,<%="'" + nivel + "'"%>,null,<%="'" + LC116 + "'"%>,<%="'" + NBS + "'"%>);"><%=objRSacesso("Descricao")%></td>
                              <td width="10%" align="center"><%=objRSacesso("unid")%></td>
                              <td width="10%" align="right"><%=objRSacesso("precounitario")%></td>
                              <td width="8%" align="center"><input type="checkbox" class="marcar" style="zoom: 1.5;" name="<%=objRSacesso("codservico")%>" id="is_<%=objRSacesso("codservico")%>"></td>
                              </tr>
                          <% end if %>
                      
                      <% else %>
                      
                          <tr style="font-family:Verdana, Arial, Helvetica, sans-serif;color:#000000;font-size:11px;" tipo="S"
                              <%
                                  if nivel = "SG" then
                                      if objRSacesso("origem") = "O" then
                                        response.write(" bgcolor='#FDE7C6'")    
                                      else
                                        response.write(" bgcolor='#FFFFFF'")
                                      end if
                                  end if
                              %>
                          >
                          
                          <td align="center" codservcomp="<%=objRSacesso("codservico")%>" unm="<%=objRSacesso("unid")%>"
                              
                              <%
                                  if nivel = "S" then
                                      %>width="15%"<%
                                  else
                                      %>width="0%"<%
                                  end if
                              %>
                          
                          >
                              <%
                                  if nivel = "S" then
                                      'response.write(Left(objRSacesso("codservico"),6))
                                      response.write(objRSacesso("codservico"))
                                  end if
                              %>
                          </td>
                          <td style="cursor: hand;" onclick="javascript:document.getElementById('is_<%=objRSacesso("codservico")%>').checked=true; PDiv(false);insereServs(<%="'" & codfrente & "'"%>,<%=codorcamento%>,<%=session("codun")%>,<%=linha%>,<%="'" + tipo + "'"%>,<%="'" + nivel + "'"%>,'<%=GM%>',<%="'" + LC116 + "'"%>,<%="'" + NBS + "'"%>);"
                              <%
                                  if nivel = "S" then
                                      %>width="63%"<%
                                  else
                                      %>width="93%"<%
                                  end if
                              %>
                          >
                              <%=objRSacesso("DescrSiiS")%>   
                          </td>
                          
                          <td width="15%">
                              <%=objRSacesso("unid")%>
                          </td>
                          
                          <td width="7%"><input type="checkbox" style="zoom: 1.5;" name="<%=objRSacesso("codservico")%>" id="is_<%=objRSacesso("codservico")%>"></td>
                          </tr>
                      
                      <% end if %>
                  
                  <%  
                      objRSacesso.MoveNext
                      wend
      
                      objRSacesso.close
                      set objRSacesso = nothing                              
                  %>
                  
            </table>
      </div> 
        
      
      <% if not ((nivel = "S") and (tipo = "B") and (codservico = "")) then %>
          <table width="100%" height="40px" border="0" style="background-color:#eee;">
                  <tr>
                        <td align="left" width="70%" style="padding: 3px;">
                            <%if nivel <> "S" then%>
                                <b>Atenção: </b>Estruture a planilha considerando índice de reajuste e PEP.
                            <%end if%>
                        </td>
                        <td align="right" width="30%">
                            <button type="button" class="btn btn-secondary btn-sm" style="height: 30px;" onclick="javascript:insereServs(<%="'" & codfrente & "'"%>,<%=codorcamento%>,<%=session("codun")%>,<%=linha%>,<%="'" + tipo + "'"%>,<%="'" + nivel + "'"%>,null,<%="'" + LC116 + "'"%>,<%="'" + NBS + "'"%>);">Inserir Itens Selecionados</button>
                            &nbsp;
                        </td>
                  </tr>
          </table> 
      <% end if %>
      
      
