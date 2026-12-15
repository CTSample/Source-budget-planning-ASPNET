<!--#include file="include/DBConnect.inc" --> 

<%

sql = "select top 1 *, DATEDIFF(day, GETDATE(), AutorizData+5) as FimDown from DownloadBancos where codUsuario="& Session("codusuario") &" order by id desc"
set bancos = Conn.Execute(sql)


if bancos.eof then

    response.redirect("bancos.asp")
    response.end
    
elseif bancos("FimDown") < 0 then

    response.redirect("bancos.asp")
    response.end
    
elseif IsNull(bancos("FimDown")) then

    response.write("Solicite a autorização ao seu Superintendente.")
    response.end
    
else 

    banco = UCase(request("banco"))
    
end if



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




'Cria o objeto para gerenciamento de arquivos
Set fs=Server.CreateObject("Scripting.FileSystemObject")

'Se já existe um arquivo para o usuário, apaga
if ((fs.FileExists("e:\Sistemas\SPO\download\Pdf\BANCO_"& banco &"_" & session("codusuario") & ".pdf")) = true) then
  fs.DeleteFile("e:\Sistemas\SPO\download\Pdf\BANCO_"& banco &"_" & session("codusuario") & ".pdf")
end if

'Espera de 1 segundo para deletar o arquivo
delay(1)

'response.write("e:\Sistemas\SPO\ProgRelat\GeraBanco.exe "& banco & " " & session("codusuario"))
'Utiliza o aplicativo para criar a planilha
Set wshShell = CreateObject ("WSCript.shell")

'--xxxxxxxxxxxxxxxxx--wshshell.run "e:\Sistemas\SPO\ProgRelat\GeraBanco.exe "& banco & " " & session("codusuario") &" "& nome &" "& login

wshshell.run "e:\Sistemas\SPO\ProgRelat\GeraBanco.exe "& banco & " " & session("codusuario")

'--response.write("e:\Sistemas\SPO\ProgRelat\GeraBanco.exe "& banco & " " & session("codusuario"))

set wshshell = nothing

'Aguarda a criação do arquivo
While ((fs.FileExists("e:\Sistemas\SPO\download\Pdf\BANCO_"& banco &"_" & session("codusuario") & ".pdf")) = false)
Wend

'Espera de 1 segundo para a criação do arquivo
delay(1)

set fs=nothing

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
'Response.Redirect("download/Pdf/BANCO_"& banco &"_" & session("codusuario") & ".pdf?x=" & Now)



'Força o download da planilha
Response.AddHeader "Content-Disposition", "attachment;filename=" & Chr(34) & "BANCO_"& banco &"_" & session("codusuario") & ".pdf" & Chr(34)
Set objStream = Server.CreateObject("ADODB.Stream")
objStream.Open
objStream.Type = 1
objStream.LoadFromFile("e:\Sistemas\SPO\download\Pdf\BANCO_"& banco &"_" & session("codusuario") & ".pdf")
Response.BinaryWrite(objStream.Read)
'objStream.Flush


objStream.Close
Set objStream = Nothing

%>





