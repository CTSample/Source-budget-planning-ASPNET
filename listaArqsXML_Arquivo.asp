<!--#include file="include/DBConnect.inc"-->

<%IF session("codgrupousuario")="10" THEN

Response.CodePage = 65001
Response.CharSet = "UTF-8"
Response.ContentType = "text/xml"

'Lista das unidades------------------------------------------------
SQL = "SELECT CAST(BulkColumn AS XML) AS XmlData FROM OPENROWSET(BULK 'G:\testeRPA\PlanilhaSPO_S4_22571_20260222191548.xml', SINGLE_BLOB) AS Conteudo;"
Set RS_XML = CONN.Execute(SQL)
'-----------------------------------------------------------------


'If Not RS_XML.EOF Then
Response.Write RS_XML("XmlData")
'End If
RS_XML.Close
conn.Close
Set RS_XML = Nothing
Set conn = Nothing

   
  ELSE
  
      Response.redirect("bemvindo.asp")
      
  END IF
%>