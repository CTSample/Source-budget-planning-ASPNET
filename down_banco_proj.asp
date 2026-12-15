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

%>

<html>
<head>
<title></title>
<meta http-equiv="pragma" content="no-cache">
</head>
<body>


<%
'Cria o objeto para gerenciamento de arquivos
Set fs=Server.CreateObject("Scripting.FileSystemObject")

'Se já existe um arquivo de planilha com preços para o usuário, apaga
if ((fs.FileExists("E:\Sistemas\SPOHana\download\planproj\Bancos\banco_"& Session("i0Atual") &".bdp")) = true) then
  fs.DeleteFile("E:\Sistemas\SPOHana\download\planproj\Bancos\banco_"& Session("i0Atual") &".bdp")
end if
                
'Utiliza o aplicativo para criar a planilha
Set wshShell = CreateObject ("WSCript.shell")

'wshshell.run "E:\Sistemas\spohana\ProgRelat\MataRelat.exe"

'Espera de 10 segundos para o encerramento do relatório
delay(5)

'response.write("E:\Sistemas\spohana\ProgRelat\R.exe PLANSAB " & codOrc & " "& Request("tipo") &"_" & session("codusuario") & " " & Request("tipo"))

Retorno = wshshell.run ("E:\Sistemas\SPOHana\download\planproj\Bancos\GeraBanco.exe", 1, False)
'Response.Write "Disparado"
    'response.write("d:\RelatSiiS.exe PLANSAB " & codOrc & " "& Request("tipo") &"_" & session("codusuario") & " " & Request("tipo"))
set wshshell = nothing

'Aguarda a criação da planilha
While ((fs.FileExists("E:\Sistemas\SPOHana\download\planproj\Bancos\banco_"& Session("i0Atual") &".bdp")) = false)
Wend

'Espera de 1 segundo para a criação do arquivo
delay(1)

set fs=nothing

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
Response.Redirect("download/planproj/Bancos/"& "banco_"& Session("i0Atual") &".bdp?x=" & Now)


%>

</body>
<html>