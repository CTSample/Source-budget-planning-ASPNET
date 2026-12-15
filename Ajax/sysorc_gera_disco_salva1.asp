<% 'https://forum.imasters.com.br/topic/196993-listar-arquivos-e-pastas-do-servidor-downloads/%>
<% 
on error resume next



Arquivo = request("DiskFile1")
Caminho = "e:\sistemas\spoHana\download\ArqsSPO\"
 
Const adTypeBinary = 1 
Response.Clear 
Set objStream = Server.CreateObject("ADODB.Stream") 
objStream.Open 
objStream.Type = adTypeBinary 

'Caminho completo do arquivo para download 
objStream.LoadFromFile Caminho & Arquivo

'Somente o nome do arquivo 
Response.AddHeader "Content-Disposition", "attachment; filename=" & Arquivo 
Response.AddHeader "Content-Length", objStream.size 
Response.Charset = "UTF-8" 

'O ContentType da extensão do arquivo ** '
Response.ContentType = "application/asp" 

for i = 0 to objStream.size 	
  i = i + 256000 	
  Response.BinaryWrite(objStream.Read(i)) 	
  Response.Flush 
next 

objStream.Close 
Set objStream = Nothing 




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
%>