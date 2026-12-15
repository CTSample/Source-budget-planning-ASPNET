<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
Server.ScriptTimeout=950000000
conn.CommandTimeout=950000000

Response.CharSet = "ISO-8859-1"
Response.CodePage = 28591

Session.LCID = 1046

Response.ContentType = "application/vnd.ms-excel"
Response.AddHeader "Content-Disposition", "attachment; filename=LICS_"& session("codusuario") &".xls"

'CodLicita = Request("CodLicitacao")
'CodLicitante = Request("CodLicitante")

listaOrcs = Request("listaOrcs")

%>


<html>
<title></title>
<body>

<%
          
      SQL = "(select licx.codorcamento as idSPO, licx.Numero, licx.RC_SiiS, Right('0'+Cast(p.codfrente+p.counter as varchar(8)),8) as item, p.nome, p.codservico, p.unmed as unmed, licx.MesAnoLicitacao,"
      SQL = SQL & " Replace(Convert(decimal(14, 2),p.coeficiente),'.',',') as quant, Replace(Convert(decimal(14, 2),p.precounitario),'.',',') as sab, Replace(Convert(decimal(14, 2),p.precounitario*p.coeficiente),'.',',') as totalsab ,"
      SQL = SQL & " licx.MesAnoProposta, Replace(Convert(decimal(14, 2),l1.valor),'.',',') as punitl1, Replace(Convert(decimal(14, 2),l1.valor*p.coeficiente),'.',',') as totall1, ltt.Razao_Social"
      SQL = SQL & " from"
      SQL = SQL & " (select  fs.codorcamento, fs.codfrente, s.codservicosiis as codservico,"
      SQL = SQL & " s.codservico as codservicoantigo, fs.coeficiente, fs.counter, s.descrsiis as nome, un.Nome as unmed, ps.PrecoUnitario"
      SQL = SQL & " from spo.dbo.frenteservico fs"
      SQL = SQL & " INNER JOIN spo.dbo.Orcamento o ON o.CodOrcamento=fs.CodOrcamento"
      SQL = SQL & " INNER JOIN spo.dbo.servico s ON fs.CodServico=s.CodServico"
      SQL = SQL & " INNER JOIN spo.dbo.unidademedida un ON s.CodUnidadeMedida=un.CodUnidadeMedida"
      SQL = SQL & " INNER JOIN spo.dbo.precoservico ps ON ps.CodServico=s.CodServico and ps.anomes=o.DataI0"
      SQL = SQL & " where o.codorcamento IN ("& listaOrcs &")"

      SQL = SQL & " UNION"
      
      SQL = SQL & " select s.codorcamento, fs.codfrente, (s.codservicoespecial), s.codservicoespecial, fs.coeficiente, fs.counter, s.Nome, un.Nome as unmed,s.PrecoUnitario"
      SQL = SQL & " from spo.dbo.frenteservico fs"
      SQL = SQL & " INNER JOIN spo.dbo.servicoespecial s ON fs.CodServico=s.CodServicoEspecial and s.CodOrcamento=fs.CodOrcamento"
      SQL = SQL & " INNER JOIN spo.dbo.unidademedida un ON s.CodUnidadeMedida=un.CodUnidadeMedida"
      SQL = SQL & " where s.codorcamento IN ("& listaOrcs &")"
      SQL = SQL & " ) p"
      'SQL = SQL & " inner join spo.dbo.SysOrcLicitacao licx ON licx.CodOrcamento=p.CodOrcamento and licx.Audit=1"
      SQL = SQL & " inner join spo.dbo.SysOrcLicitacao licx ON licx.CodOrcamento=p.CodOrcamento"
      SQL = SQL & " inner join spo.dbo.SysOrcLicitante ltt ON licx.id=ltt.Id_Licitacao and ltt.Status=2"
      SQL = SQL & " inner join spo.dbo.sysorcorcamento l1 ON p.codfrente=l1.codfrente and p.codservicoantigo=l1.codservico and licx.Id=l1.Id_Licitacao and ltt.ID=l1.id_licitante"
      
      SQL = SQL & ")"
      SQL = SQL & " order by licx.Dt_Fechamento DESC, CAST(Substring(licx.numero,PATINDEX('%/%', licx.numero)+1,2) AS INT) DESC," 
      SQL = SQL & " CAST(REPLACE(Substring(licx.numero,1,PATINDEX('%/%', licx.numero)-1),'.','') AS INT) DESC, licx.codorcamento DESC, item"
            
            
            
Set Rs=Server.CreateObject("ADODB.Recordset")
Set RS = CONN.Execute(SQL) 
'response.write(SQL)

%>


<table border="1">

    <tr>
        <td>idSPO</td>
        <td>Numero</td>
        <td>RC_SiiS</td>
        <td>Item</td>
        <td>Descrição</td>
        <td>codservico</td>
        <td>Unid.</td>
        <td>MesAnoLicitacao</td>
        <td>Quant.</td>
        <td>Vl. Unit.</td>
        <td>Vl. Total</td>
        <td>MesAnoProposta</td>
        <td>Vl. Unit. Lic.</td>    
        <td>Vl. Total Lic.</td>
        <td>Razao_Social</td>
    </tr>

<%Do While (not RS.Eof)%>

        <tr>
            <td><%=RS("idSPO")%></td>
            <td><%=RS("Numero")%></td>
            <td><%=RS("RC_SiiS")%></td>
            <td><%=RS("item")%></td>
            <td><%=RS("nome")%></td>
            <td><%=RS("codservico")%></td>
            <td><%=RS("unmed")%></td>
            <td><%=RS("MesAnoLicitacao")%></td>
            <td><%=RS("quant")%></td>
            <td><%=RS("sab")%></td>
            <td><%=RS("totalsab")%></td>
            <td><%=RS("MesAnoProposta")%></td>
            <td><%=RS("punitl1")%></td>    
            <td><%=RS("totall1")%></td>
            <td><%=RS("Razao_Social")%></td>
        </tr>
<%
RS.MoveNext
Loop
%>

</table>



</body>
<html>