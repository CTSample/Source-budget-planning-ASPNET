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
   caminhoRegulas = "e:\sistemas\spo\download\Regula\"& i0 &"\"
else
   caminhoRegulas = "e:\Sistemas\SPO\download\Regula\"
end if

caminhoDownload = "e:\Sistemas\SPO\download\temp_regulasZIP\"
Arquivo = codorcamento & ".zip"
CamArquivo = "download\temp_regulasZIP\" & codorcamento & ".zip"

SQL = "select distinct (s.regula2+'.pdf') as regula from Servico s"
SQL = SQL & " inner join FrenteServico f ON s.CodServico=f.CodServico"
SQL = SQL & " where f.CodOrcamento=" & codorcamento
'SQL = SQL & " order by regula"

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
    'regulas = regulas & " " & caminhoRegulas & RS("regula")
    'Set wshShell = CreateObject ("WSCript.shell")
    'wshshell.run "E:\Sistemas\SPO\7z.exe a -tzip " & caminhoDownload & codorcamento &".zip " & caminhoRegulas & RS("regula"), 0, True
    'set wshshell = nothing
    
    listaArquivos = listaArquivos & caminhoRegulas & RS("regula") & " "
    
    RS.MoveNext
Loop




if temRegula then

    Set wshShell = CreateObject ("WSCript.shell")
                                                  
    'wshshell.run "E:\Sistemas\SPO\7z.exe a -tzip " & caminhoDownload & codorcamento &".zip" & regulas
    wshShell.Run "E:\Sistemas\SPO\7z.exe a -tzip " & caminhoDownload & codorcamento & ".zip " & listaArquivos, 0, True
    
        
    set wshshell = nothing
    
    'Aguarda a criação
    While ((fs.FileExists("e:\Sistemas\SPO\download\temp_regulasZIP\"& codorcamento & ".zip")) = false)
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