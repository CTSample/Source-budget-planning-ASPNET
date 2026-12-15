<!--#include virtual="spohana/include/DBConnect.inc"-->

<%
'Traz a acentuação corretamente.        
Response.Charset="ISO-8859-1"

codorcamento = request("codorcamento")
codfrente = request("codfrente")
codservico = request("codservico") 
tipo = request("tipo")
nivel = request("nivel")
%>


<%                                          
  'Se o tipo for "Banco" ou "Especial"
  if tipo = "B" then
        'sql = "select top 1 fs.codfrente, (fs.codfrente+fs.counter) as CodfrenteServ, s.descricao as nome, fs.codservico, s.codservicoSIIS, un.nome as unimed, fs.coeficiente, ps.precounitario" 
        'sql = sql + " from frenteservico fs, orcamento orc, precoservico ps, servico s, unidademedida un" 
        'sql = sql + " where orc.codorcamento=fs.codorcamento and orc.codorcamento = "& codorcamento &" and" 
        'sql = sql + " fs.codfrente="& codfrente &" and"
        'sql = sql + " fs.codservico=ps.codservico and orc.datai0=anomes and"
        'sql = sql + " fs.codservico=s.codservico and" 
        'sql = sql + " s.codunidademedida=un.codunidademedida order by fs.counter desc"
        
        sql = "select top 1 fs.codfrente, (fs.codfrente+fs.counter) as CodfrenteServ, s.DescrCompleta as nome, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, un.nome as unimed, fs.coeficiente, ps.precounitario"
        sql = sql + " from frenteservico fs"
        sql = sql + " inner join orcamento orc ON orc.codorcamento=fs.codorcamento"
        sql = sql + " inner join banco.dbo.precoservico ps ON fs.codservicoNOVO=ps.codservico and orc.datai0=ps.anomes"
        sql = sql + " inner join banco.dbo.servicos s ON fs.codservicoNOVO=s.codservico"
        sql = sql + " inner join banco.dbo.unidademedida un ON s.codunidademedida=un.codunidademedida"
        sql = sql + " where s.Status=2 and s.Tipo_BE='1' and orc.codorcamento = "& codorcamento &" and fs.codfrente="& codfrente
        sql = sql + " order by fs.counter desc"
        
  elseif tipo = "E" then
        '*********** SERVIÇO ESPECIAL COM SE0000
        'sql = "select top 1 fs.codfrente, (fs.codfrente+fs.counter) as CodfrenteServ, s.nome, fs.codservico, ('SE'+REPLICATE('0',4)+s.codservicoespecial) as codservicoSIIS, un.nome as unimed, fs.coeficiente, s.precounitario" 
        'sql = "select top 1 fs.codfrente, (fs.codfrente+fs.counter) as CodfrenteServ, s.nome, fs.codservico, s.codservicoespecial as codservicoSIIS, un.nome as unimed, fs.coeficiente, s.precounitario"
        'sql = sql + " from frenteservico fs, servicoespecial s, unidademedida un" 
        'sql = sql + " where s.codorcamento=fs.codorcamento and s.codorcamento = "& codorcamento &" and" 
        'sql = sql + " fs.codfrente="& codfrente &" and"
        'sql = sql + " fs.codservico=s.codservicoespecial and"
        'sql = sql + " s.codunidademedida=un.codunidademedida order by fs.counter desc"
        
        sql = "select top 1 fs.codfrente, (fs.codfrente+fs.counter) as CodfrenteServ, s.DescrCompleta nome, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, un.nome as unimed, fs.coeficiente, p.precounitario"
        sql = sql + " from frenteservico fs"
        sql = sql + " inner join banco.dbo.servicos s ON fs.codservicoNOVO=s.codservico" 
        sql = sql + " inner join PrecoServicoEspecial p ON P.codorcamento=fs.codorcamento and p.codservico=s.codservico"
        sql = sql + " inner join unidademedida un ON s.codunidademedida=un.codunidademedida"
        sql = sql + " where s.Status=2 and s.Tipo_BE='2' and p.codorcamento = "& codorcamento &" and fs.codfrente="& codfrente
        sql = sql + " order by fs.counter desc"

  elseif tipo = "GE" then         
        'if Len(codfrente)=10 then
        ''    inicCodfrente = CInt(left(codfrente,1))
        'elseif Len(codfrente)=11 then
        ''    inicCodfrente = CInt(left(codfrente,2))
        'else
        ''    inicCodfrente = CInt(left(codfrente,3))
        'end if
        
        if Len(codfrente)=7 then
            inicCodfrente = CInt(left(codfrente,1))
        else
            inicCodfrente = CInt(left(codfrente,2))
        end if
        
        sql = "select top 1 codfrente, nomefrente as nome, codservico as codservicoSIIS" 
        sql = sql + " from orcamentofrente" 
        sql = sql + " where codorcamento = "& codorcamento &" and" 
        sql = sql + " codfrente like '"& inicCodfrente &"%'"
        sql = sql + " order by codfrente desc"
  elseif tipo = "SGE" then
        if Len(codfrente)=7 then
            inicCodfrente = CInt(left(codfrente,3))
        else
            inicCodfrente = CInt(left(codfrente,4))
        end if
        
        sql = "select top 1 codfrente, nomefrente as nome, codservico as codservicoSIIS" 
        sql = sql + " from orcamentofrente" 
        sql = sql + " where codorcamento = "& codorcamento &" and" 
        sql = sql + " codfrente like '"& inicCodfrente &"%'"
        sql = sql + " order by codfrente desc"
  else
  
        'if Len(codfrente)=10 then
        ''    inicCodfrente = CInt(left(codfrente,1))
        'elseif Len(codfrente)=11 then
        ''    inicCodfrente = CInt(left(codfrente,2))
        'else
        ''    inicCodfrente = CInt(left(codfrente,3))
        'end if
        
        if nivel = "SG" then
            if Len(codfrente)=7 then
                inicCodfrente = CInt(left(codfrente,3))
            else
                inicCodfrente = CInt(left(codfrente,4))
            end if
        else
            if Len(codfrente)=7 then
                inicCodfrente = CInt(left(codfrente,1))
            else
                inicCodfrente = CInt(left(codfrente,2))
            end if
        end if
        
        'sql = "select orcf.codfrente, orcf.nomefrente as nome, s.codservicoSIIS" 
        'sql = sql + " from orcamentofrente orcf, servico s" 
        'sql = sql + " where orcf.codorcamento = "& codorcamento &" and" 
        'sql = sql + " orcf.codservico=s.codservico and orcf.codfrente like '"& inicCodfrente &"%' and"
        'sql = sql + " orcf.codservico = '"& codservico & "'"
        
        sql = "select codfrente, nomefrente as nome"
        sql = sql + " from orcamentofrente"
        sql = sql + " where codorcamento = "& codorcamento &" and codfrente like '"& inicCodfrente &"%' and CodGrupo = " & codservico
        
  end if 

  set rss = Conn.Execute(sql)
%>
    
<%if nivel = "S" then%>

    <table width="100%" id="ServRetorno" teste="xxx">
    <tr>
      <td width="1%">&nbsp;</td>
      <td width="9%"><%=rss("CodfrenteServ")%></td>
      <td width="35%"><%=rss("nome")%></td>
      <td width="9%"><%=rss("codservico")%></td>
      <td width="6%"><%=rss("UniMed")%></td>
      <td width="10%"><%=rss("Coeficiente")%></td>
      <td width="10%"><%=rss("Precounitario")%></td>
      <td width="10%">&nbsp;</td>
      <td width="10%">&nbsp;</td>
    </tr>
    </table>
    
<%else%>

    <table width="100%" id="ServRetorno" teste="xxx">
    <tr>
      <td width="1%">&nbsp;</td>
      <td width="9%"><%=rss("Codfrente")%></td>
      <td width="35%"><%=rss("nome")%></td>
      <td width="9%"><%'=rss("codservicoSIIS")%></td>
      <td width="6%">&nbsp;</td>
      <td width="10%">&nbsp;</td>
      <td width="10%">&nbsp;</td>
      <td width="10%">&nbsp;</td>
      <td width="10%">&nbsp;</td>
    </tr>
    </table>
    
<%end if%>


<%  
    rss.close
    set rss = nothing                              
%>