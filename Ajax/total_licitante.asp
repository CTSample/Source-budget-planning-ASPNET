<!--#include virtual="spohana/include/DBConnect.inc"-->

<%

'Traz a acentuação corretamente.
Response.Charset="ISO-8859-1"                                                                                                             

codLicita = request("codLicita")

sql = "select SUM(total) as total from" 
sql = sql + " ("
sql = sql + " select (Round(f.coeficiente*lo.Valor,2)) as total"
sql = sql + " from frenteservico f"
sql = sql + " inner join SysOrcLicitacao l ON l.CodOrcamento=f.CodOrcamento"
sql = sql + " inner join SysOrcLicitante lt ON l.Id=lt.Id_Licitacao and Status=2"
sql = sql + " inner join SysOrcOrcamento lo ON l.Id=lo.Id_Licitacao and lt.Id=lo.Id_Licitante and f.CodServicoNovo=lo.CodServicoNovo and f.CodFrente=lo.CodFrente"
sql = sql + " where l.Id=" & codLicita
sql = sql + " ) totLicitante"

set result = Conn.Execute(sql)

response.write( FormatNumber(result("total"),2) )

%>


            

            
            
      
                        
                        
                        
        
                  