<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%

Response.ContentType = "application/vnd.ms-excel"
Response.AddHeader "Content-Disposition", "attachment; filename=Plan_"& session("codusuario") &".xls"

Server.ScriptTimeout=950000000
conn.CommandTimeout=950000000
%>

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 05/12/2012
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Exportação de planilha
  '------------------------------------------------------------------------------------------------
  
CodOrcamento = Request("CodOrcamento")
%>




                      <!--Julio - 03/10/06----------------------------------
                    	 BLOQUEIO ACESSO NÃO AUTORIZADO-->
                      <%
                      if CodOrcamento = "" then
                    	 CodOrcamentoTemp = 0
                      else
                    	 CodOrcamentoTemp = CodOrcamento
                      end if
                    
                      %>
                    
                      <!--#include file="include/bloqueio.asp"-->
                    
                      <!---------------------------------------------------->






<html>
<title></title>
<body>

<%
'Cria o objeto para gerenciamento de arquivos                                                                                                                                          
'-------Set fs=Server.CreateObject("Scripting.FileSystemObject")

'Copia o arquivo modelo para a pasta de download e sobrescreve se já existir 
'-------fs.CopyFile "e:\SPO\include\ModeloExp.xlsm","\\10.7.18.96\spo$\Plan_" & session("codusuario") & ".xlsm",true

      'SQL = "EXECUTE pesPlanilha8CASAS " & CodOrcamento & ",'%'"
                                 
      'SQL = "select codfrente as ITEM, nome as ESPEC, codservicoSIIS as NPRECO, nomeum as UNID, quant as QUANT,precounitario as PUNIT, total from ("
      'SQL = SQL & " select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as" 
      'SQL = SQL & " codfrente, s.DescrSiiS as nome, s.Descricao, fs.codservico, s.codservicoSIIS, um.nome as nomeum, Replace(fs.coeficiente,'.',',') as quant, "
      'SQL = SQL & " Replace(prc.precounitario,'.',',') as precounitario, Replace((Round(fs.coeficiente*prc.precounitario,2)),'.',',') as total"
      'SQL = SQL & " from orcamento orc, precoservico prc, frenteservico fs, servico s, unidademedida um"
      'SQL = SQL & " where (fs.codservico = prc.codservico) and (orc.codorcamento = fs.codorcamento) and" 
      'SQL = SQL & " (orc.datai0 = prc.anomes) and (fs.codservico = s.codservico) and" 
      'SQL = SQL & " (s.codunidademedida = um.codunidademedida) and (orc.codorcamento = "& CodOrcamento &")"
      'SQL = SQL & " UNION"
      'SQL = SQL & " select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END +" 
      'SQL = SQL & " Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente, s.nome, null, fs.codservico,(/*'SE'+REPLICATE('0',4)+*/s.codservicoespecial), um.nome as nomeum," 
      'SQL = SQL & " Replace(fs.coeficiente,'.',',') as quant, Replace(s.precounitario,'.',','), Replace((Round(fs.coeficiente*s.precounitario,2)),'.',',') as total"
      'SQL = SQL & " from frenteservico fs, servicoespecial s, unidademedida um"
      'SQL = SQL & " where (fs.codorcamento = s.codorcamento) and (fs.codservico = s.codservicoespecial) and" 
      'SQL = SQL & " (s.codunidademedida = um.codunidademedida) and (fs.codorcamento = "& CodOrcamento &")"
      'SQL = SQL & " UNION"
      'SQL = SQL & " select Cast((CASE WHEN LEN(codfrente) < 8 THEN '0' ELSE '' END + Cast(codfrente as varchar(8))) as varchar(8)) as codfrente,orcf.nomefrente as nome,null,s.codservico,codservicoSIIS,null,null,null,null"
      'SQL = SQL & " from orcamentofrente orcf LEFT JOIN servico s"
      'SQL = SQL & " ON orcf.codservico = s.codservico where (orcf.codorcamento = "& CodOrcamento &")) Planilha"
      'SQL = SQL & " order by codfrente"
      
      
      'HANA
      SQL = "select codfrente as ITEM, nome as ESPEC, codservicoSIIS as NPRECO, nomeum as UNID, quant as QUANT,precounitario as PUNIT, total from ("
      SQL = SQL & " select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as"
      SQL = SQL & " codfrente, s.DescrCompleta as nome, s.DescrSiiS as Descricao, fs.codservico, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservicoSIIS, um.nome as nomeum, Replace(fs.coeficiente,'.',',') as quant," 
      SQL = SQL & " Replace(prc.precounitario,'.',',') as precounitario, Replace((Round(fs.coeficiente*prc.precounitario,2)),'.',',') as total"
      SQL = SQL & " from orcamento orc"
      SQL = SQL & " inner join banco.dbo.precoservico prc ON (orc.datai0 = prc.anomes)"
      SQL = SQL & " inner join frenteservico fs ON (fs.CodServicoNovo = prc.codservico) and (orc.codorcamento = fs.codorcamento)"
      SQL = SQL & " inner join banco.dbo.servicos s ON (fs.CodServicoNovo = s.codservico)"
      SQL = SQL & " inner join banco.dbo.unidademedida um ON (s.codunidademedida = um.codunidademedida)"
      SQL = SQL & " where  (s.Status=2) and (s.Tipo_BE='1') and (orc.codorcamento = "& CodOrcamento &")"
      SQL = SQL & " UNION"
      SQL = SQL & " select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END +"
      SQL = SQL & " Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente, s.DescrSiiS as nome, s.DescrCompleta, fs.codservico, CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')), um.nome as nomeum,"
      SQL = SQL & " Replace(fs.coeficiente,'.',',') as quant, Replace(p.precounitario,'.',','), Replace((Round(fs.coeficiente*p.precounitario,2)),'.',',') as total"
      SQL = SQL & " from frenteservico fs"
      SQL = SQL & " inner join banco.dbo.servicos s ON (fs.CodServicoNovo = s.codservico)"
      SQL = SQL & " inner join PrecoServicoEspecial p ON (fs.codorcamento = p.codorcamento) and (fs.CodServicoNovo = p.codservico)"
      SQL = SQL & " inner join banco.dbo.unidademedida um ON (s.codunidademedida = um.codunidademedida)"
      SQL = SQL & " where (s.Status=2) and (s.Tipo_BE='2') and (fs.codorcamento = "& CodOrcamento &")"
      SQL = SQL & " UNION"
      SQL = SQL & " select Cast((CASE WHEN LEN(codfrente) < 8 THEN '0' ELSE '' END + Cast(codfrente as varchar(8))) as varchar(8)) as codfrente,orcf.nomefrente as nome,null,s.codservico,codservicoSIIS,null,null,null,null"
      SQL = SQL & " from orcamentofrente orcf LEFT JOIN servico s"
      SQL = SQL & " ON orcf.codservico = s.codservico where (orcf.codorcamento = "& CodOrcamento &")) Planilha"
      SQL = SQL & " order by codfrente"
      
                                                                                                                                                      
      'response.write(SQL)
      '--------conn.Execute("INSERT INTO OPENROWSET ('Microsoft.ACE.OLEDB.12.0', 'EXCEL 12.0;Database=\\10.7.25.89\e$\SPO\download\Xls\Plan_" & session("codusuario") & ".xlsm','SELECT ITEM,ESPEC,NPRECO,UNID,QUANT,PUNIT,TOTAL FROM [Planilha$]')" & SQL)
      '--------response.write("INSERT INTO OPENROWSET ('Microsoft.ACE.OLEDB.12.0', 'EXCEL 12.0;Database=\\10.7.25.89\e$\SPO\download\Xls\Plan_" & session("codusuario") & ".xlsm','SELECT ITEM,ESPEC,NPRECO,UNID,QUANT,PUNIT,TOTAL FROM [Planilha$]')" & SQL)
      '<<<<<<<<<<<<<<<<<conn.Execute("INSERT INTO OPENROWSET ('Microsoft.ACE.OLEDB.12.0', 'EXCEL 12.0;Database=d:\spoSIIS\download\Plan_" & session("codusuario") & ".xlsm','SELECT ITEM,ESPEC,NPRECO,UNID,QUANT,PUNIT,TOTAL FROM [Planilha$]')" & SQL) 
       

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
      '--------Response.Redirect("download/Xls/Plan_"& session("codusuario") & ".xlsm?x=" & Now)

Set Rs=Server.CreateObject("ADODB.Recordset")
Set RS = CONN.Execute(SQL) 
%>

<table>
<%Do While (not RS.Eof)%>

        <tr>              
            <td><%=RS("ITEM")%></td>
            <td><%=RS("ESPEC")%></td>
            <td><%=RS("NPRECO")%></td>
            <td><%=RS("UNID")%></td>
            <td><%=RS("QUANT")%></td>
            <td><%=RS("PUNIT")%></td>
            <td><%=RS("TOTAL")%></td>
            
        </tr>
<%
RS.MoveNext
Loop
%>
</table>



</body>
<html>
