<!--#include file="include/DBConnect.inc" --> 

<%
Dados = request("Dados")
ArrayDados = Split(Dados, "@", -1, 1)

'obj = CStr(ArrayDados(0))
'i0 = ArrayDados(1)
codOrc = ArrayDados(2)
'numLicit = ArrayDados(3)
'Unid = ArrayDados(4)
idLicita = CInt(ArrayDados(5))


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

<script LANGUAGE="javascript">
function DivAguarde(visivel){  
  var conteudo = document.getElementById("divAguarde");
  
  if (visivel){
    conteudo.style.display = "block";
  }
  else{
    conteudo.style.display = "none";
  }
}
</script>

<style>
#divAguarde {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 50%; 
        top: 60%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000; /* Faz com que fique sobre todos os elementos da página */
}

</style>

</head>
<body>


<!--#include file="include/bloqueio_Licita.asp"-->


<div id="divAguarde" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
    <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
      <tr>
        <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
        <td>&nbsp;<i>Aguarde...</i></td>
      </tr>
    </table>                            
</div>

<%
'Cria o objeto para gerenciamento de arquivos
Set fs=Server.CreateObject("Scripting.FileSystemObject")

'Se já existe um arquivo de planilha com preços para o usuário, apaga
if ((fs.FileExists("E:\Sistemas\spohana\download\pdf\"& Request("tipo") &"_" & session("codusuario") & ".pdf")) = true) then
  fs.DeleteFile("E:\Sistemas\spohana\download\pdf\"& Request("tipo") &"_" & session("codusuario") & ".pdf")
end if

'Utiliza o aplicativo para criar a planilha
Set wshShell = CreateObject ("WSCript.shell")

wshshell.run "E:\Sistemas\spohana\ProgRelat\MataRelat.exe"

'Espera de 10 segundos para o encerramento do relatório
delay(5)

'response.write("E:\Sistemas\spohana\ProgRelat\R.exe PLANSAB " & codOrc & " "& Request("tipo") &"_" & session("codusuario") & " " & Request("tipo"))

Retorno = wshshell.run ("E:\Sistemas\spohana\ProgRelat\R.exe PLANSAB " & codOrc & " "& Request("tipo") &"_" & session("codusuario") & " " & Request("tipo"), 1, False)
'Response.Write "Disparado"
    'response.write("d:\RelatSiiS.exe PLANSAB " & codOrc & " "& Request("tipo") &"_" & session("codusuario") & " " & Request("tipo"))
set wshshell = nothing

'Aguarda a criação da planilha
While ((fs.FileExists("E:\Sistemas\spohana\download\pdf\"& Request("tipo") &"_" & session("codusuario") & ".pdf")) = false)
Wend

'Espera de 1 segundo para a criação do arquivo
delay(1)

set fs=nothing

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
Response.Redirect("download/pdf/"& Request("tipo") &"_" & session("codusuario") & ".pdf?x=" & Now)

'Força o download da planilha
'Response.AddHeader "Content-Disposition", "attachment;filename=" & Chr(34) & Request("tipo") &"_" & session("codusuario") & ".pdf" & Chr(34)
'Set objStream = Server.CreateObject("ADODB.Stream")
'objStream.Open
'objStream.Type = 1
'objStream.LoadFromFile("d:\spoSIIS\download\"& Request("tipo") &"_" & session("codusuario") & ".pdf")
'Response.BinaryWrite(objStream.Read)


%>

<!--DESCARREGA O "AGUARDE"--------------------------------->
<script>
    var conteudo = document.getElementById("divAguarde");
    conteudo.style.display = "none";
</script>

</body>
<html>