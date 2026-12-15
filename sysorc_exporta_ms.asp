<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%

Response.ContentType = "application/vnd.ms-excel"
Response.AddHeader "Content-Disposition", "attachment; filename=ListaMatServ_"& session("codusuario") &".xls"

Server.ScriptTimeout=950000000
conn.CommandTimeout=950000000
%>

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 05/04/2026
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Exportação de planilha
  '------------------------------------------------------------------------------------------------
  
CodLicita = Request("CodLicita")
CodLicitt = Request("CodLicitt")
%>




                      <!--Julio - 03/10/06----------------------------------
                    	 BLOQUEIO ACESSO NÃO AUTORIZADO-->
                      
                    
                      <!---------------------------------------------------->






<html>
<title></title>
<body>

<%
      
      SQL = "select distinct CONCAT(s.Tipo_BE,FORMAT(o.CodServicoNovo, '00000000')) as codservico, s.DescrCompleta, o.LC116, o.NBS"
      SQL = SQL & " from SysOrcOrcamento o"
      SQL = SQL & " inner join banco.dbo.Servicos s ON s.CodServico=o.CodServicoNovo"
      SQL = SQL & " left join Interm_SPO_SAP i ON o.CodServicoNovo=i.CodServico and o.LC116=i.LC116 and o.NBS=i.NBS"
      SQL = SQL & " where s.Status=2 and i.CodServico is null and o.Id_Licitacao="& CodLicita &" and o.Id_Licitante=" & CodLicitt

      
Set Rs=Server.CreateObject("ADODB.Recordset")
Set RS = CONN.Execute(SQL) 
%>

<table>
<%Do While (not RS.Eof)%>

        <tr>              
            <td><%=RS("codservico")%></td>
            <td><%=RS("DescrCompleta")%></td>
            <td><%=RS("LC116")%></td>
            <td><%=RS("NBS")%></td>
        </tr>
<%
RS.MoveNext
Loop
%>
</table>

<%
RS.Close
'RS = nothing
%>

</body>
</html>
