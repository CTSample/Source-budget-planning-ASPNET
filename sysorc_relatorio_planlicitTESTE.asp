<!--#include file="include/DBConnect.inc" --> 

<%                                                              


if request.ServerVariables("HTTP_REFERER")="http://10.7.16.93/spo/pesq_plans_interno.asp" then
    CodLicita = Request("CodLicitacao")
    Tipo = "Planilha"
    idLicita = CodLicita
else
    Dados = Request("Dados")
    ArrayDados = Split(Dados, "@", -1, 1)
    
    CodLicitante = Request("CodLicitante")
    Tipo = Request("Tipo")
    i0 = CStr(ArrayDados(6))
    numero = CStr(ArrayDados(3))
    un = CStr(ArrayDados(4))
    CodLicita = CInt(ArrayDados(5))
    idLicita = CodLicita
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

%>

<html>
<title></title>
<body>


<!--#include file="include/bloqueio_Licita.asp"-->


<%

if request.ServerVariables("SCRIPT_NAME") <> "/spo/pesq_plans_interno.asp" then


'Cria o objeto para gerenciamento de arquivos
Set fs=Server.CreateObject("Scripting.FileSystemObject")

'Se já existe um arquivo de planilha com preços para o usuário, apaga
if ((fs.FileExists("e:\Sistemas\spo\download\pdf\Lic_"& Tipo &"_" & session("codusuario") & ".pdf")) = true) then
  fs.DeleteFile("e:\Sistemas\spo\download\pdf\Lic_"& Tipo &"_" & session("codusuario") & ".pdf")
end if

'Utiliza o aplicativo para criar a planilha
Set wshShell = CreateObject ("WSCript.shell")
      
wshshell.run "e:\Sistemas\SPO\ProgRelat\R.exe PLANLICIT " & CodLicita & " " & CodLicitante & " " & Tipo &"_" & session("codusuario") & " " & Tipo

set wshshell = nothing                            

'Aguarda a criação da planilha
While ((fs.FileExists("e:\Sistemas\spo\download\pdf\Lic_"& Tipo &"_" & session("codusuario") & ".pdf")) = false)
Wend

'Espera de 1 segundo para a criação do arquivo
delay(1)

set fs=nothing
                     
'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
Response.Redirect("download/pdf/Lic_"& Tipo &"_" & session("codusuario") & ".pdf?x=" & Now)


end if
%>

</body>
<html>