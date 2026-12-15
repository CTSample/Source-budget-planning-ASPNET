<!--#include file="include/DBConnect.inc" --> 

<%               
                                               
CodLicitante = Request("CodLicitante")

if request.ServerVariables("HTTP_REFERER")="http://10.7.16.93/spo/pesq_plans_interno.asp" then
    CodLicita = Request("CodLicitacao")
    Tipo = "Planilha"
else
    Dados = Request("Dados")
    ArrayDados = Split(Dados, "@", -1, 1)
    
    Tipo = Request("Tipo")
    i0 = CStr(ArrayDados(6))
    numero = CStr(ArrayDados(3))
    un = CStr(ArrayDados(4))
    CodLicita = CInt(ArrayDados(5))
end if


idLicita = CodLicita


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



'Cria o objeto para gerenciamento de arquivos
Set fs=Server.CreateObject("Scripting.FileSystemObject")

'Se já existe um arquivo de planilha com preços para o usuário, apaga
if ((fs.FileExists("e:\Sistemas\SPO_D1\download\pdf\Lic_"& Tipo &"_" & session("codusuario") & ".pdf")) = true) then
  fs.DeleteFile("e:\Sistemas\SPO_D1\download\pdf\Lic_"& Tipo &"_" & session("codusuario") & ".pdf")
end if

'Utiliza o aplicativo para criar a planilha
Set wshShell = CreateObject ("WSCript.shell")
      
wshshell.run "E:\Sistemas\SPO_D1\ProgRelat\MataRelat.exe"

'Espera de 10 segundos para o encerramento do relatório
delay(10)      
      
wshshell.run "e:\Sistemas\SPO_D1\ProgRelat\R_RFP.exe PLANLICIT " & CodLicita & " " & CodLicitante & " " & Tipo &"_" & session("codusuario") & " " & Tipo

set wshshell = nothing                            

'Aguarda a criação da planilha
While ((fs.FileExists("e:\Sistemas\SPO_D1\download\pdf\Lic_"& Tipo &"_" & session("codusuario") & ".pdf")) = false)
Wend

'Espera de 1 segundo para a criação do arquivo
delay(1)

set fs=nothing
                     
'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
Response.Redirect("download/pdf/Lic_"& Tipo &"_" & session("codusuario") & ".pdf?x=" & Now)



%>

</body>
<html>