<% 'https://forum.imasters.com.br/topic/196993-listar-arquivos-e-pastas-do-servidor-downloads/%>
<% 

if Right(Request.QueryString("arquivo"),4) = ".doc"  then
    Arquivo = Request.QueryString("arquivo")
else
    Arquivo = Request.QueryString("arquivo") & ".pdf"
end if

i0 = Request.QueryString("i0")

if i0 >= 202301 then
   Caminho = "e:\sistemas\spoHana\download\Regula\"& i0 &"\"
else
   Caminho = "e:\sistemas\spoHana\download\Regula\"  
end if

'Caminho = Request.QueryString("path")
 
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
%>