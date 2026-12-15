<!--#include file="include/DBConnect.inc"-->

<%IF session("codgrupousuario")="10" THEN

      Dim SQL, RS_XML

      on error resume next

      SQL = "EXEC ListaArqsXML"
      
      Set RS_XML = CONN.Execute(SQL)
      
      If RS_XML Is Nothing Then
          Response.Write "Erro: Recordset não retornado."
      ElseIf RS_XML.EOF Then
          Response.Write "Nenhum arquivo encontrado."
      Else
          Do Until RS_XML.EOF
              If Not IsNull(RS_XML(0)) Then
                  Response.Write "<a href='listaArqsXML_Arquivo.asp?xml=" & CStr(RS_XML(0)) & "'>"& CStr(RS_XML(0)) &"</a>" & "<br>"
              End If
              RS_XML.MoveNext
          Loop
      End If
      
      If Not RS_XML Is Nothing Then
          If RS_XML.State = 1 Then RS_XML.Close
          Set RS_XML = Nothing
      End If
      
      If Err.Number <> 0 Then
         Response.write(Err.Number)
         response.write("<br>")
         response.write(Err.description)
         response.write("<br>")
         response.write(query)
         response.write("<br><br>")
         response.end
      end if
                                
      on error goto 0

ELSE
  
      Response.redirect("bemvindo.asp")
      
END IF

%>




