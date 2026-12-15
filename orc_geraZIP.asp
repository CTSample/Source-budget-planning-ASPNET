<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/ASPTimeOut.inc" -->

<%
Sub delay(nSegundos)
 
    if not isnumeric(nSegundos) then exit sub 
    
    Dim Data, hora, minuto, segundo, qMinutos, Final
    
    Data = Date
    hora = Hour(Now)
    minuto = Minute(Now)
    segundo = Second(Now)
    
    if ((segundo + nSegundos) >= 60) then
      qMinutos = (segundo + nSegundos) \ 60
      segundo = (segundo + nSegundos) - qMinutos*60
      minuto = minuto + qMinutos
    else
      segundo = segundo + nSegundos
    end if
    
    Final = CDate(Data & " " & hora & ":" & minuto & ":" & segundo) 
    
    while Final > Now
    wend

End Sub 





codorcamento = request("codorcamento")
regulas = ""  

i0 = Request.QueryString("i0")

if i0 >= 202301 then
   caminhoRegulas = "e:\sistemas\spohana\download\Regula\"& i0 &"\"
else
   caminhoRegulas = "e:\Sistemas\spohana\download\Regula\"
end if

caminhoDownload = "e:\Sistemas\spohana\download\temp_regulasZIP\"
Arquivo = codorcamento & ".zip"
CamArquivo = "download\temp_regulasZIP\" & codorcamento & ".zip"
                                                                                    
SQL = "select distinct (s.regula+'.pdf') as regula from banco.dbo.Servicos s"
SQL = SQL & " inner join FrenteServico f ON s.CodServico=f.CodServiconovo"
SQL = SQL & " where (s.Status IN (2,3)) and (not s.regula is null) and (f.CodOrcamento=" & codorcamento & ")"

Set RS = CONN.Execute(SQL) 

         
'Cria o objeto para gerenciamento de arquivos
Set fs=Server.CreateObject("Scripting.FileSystemObject")            

'Se já existe um arquivo, apaga
if ((fs.FileExists(caminhoDownload & codorcamento & ".zip")) = true) then
     fs.DeleteFile(caminhoDownload & codorcamento & ".zip")
end if
    
temRegula = false    
Dim listaArquivos
listaArquivos = ""

    


Do While not RS.Eof 
    temRegula = true
    
    if listaArquivos = "" then
        listaArquivos = "'" & caminhoRegulas & RS("regula") & "'"
    else
        listaArquivos = listaArquivos & ",'" & caminhoRegulas & RS("regula") & "'"
    end if
    
    
    RS.MoveNext
Loop




if temRegula then

    Set wshShell = CreateObject ("WSCript.shell")
                                                  
    Dim cmd
    cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -Command " & """$paths=@(" & listaArquivos & "); Compress-Archive -Path $paths -DestinationPath '" & caminhoDownload & codorcamento & ".zip'"""
    'wshShell.Run cmd
    wshShell.Run cmd, 0, True
        
    set wshshell = nothing
    
   
    'Aguarda a criação
    While ((fs.FileExists(caminhoDownload & codorcamento & ".zip")) = false)
    Wend
    
    'Espera de 1 segundo para a criação do arquivo
    delay(1)
    
    set fs=nothing
    
    
    
    'FAZ O DOWNLOAD---------------------------------------
    Response.Buffer = True
    Response.AddHeader "Content-Type","application/x-msdownload"
    Response.AddHeader "Content-Disposition","attachment; filename=" & Arquivo
    Response.Flush
    
    Set objStream = Server.CreateObject("ADODB.Stream")
    objStream.Open
    objStream.Type = 1
    objStream.LoadFromFile Server.MapPath(CamArquivo)
    Response.BinaryWrite objStream.Read
    objStream.Close
    Set objStream = Nothing
    Response.Flush
    
    
end if

%>