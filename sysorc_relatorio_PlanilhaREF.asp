<!--#include file="include/DBConnect.inc" --> 

<%
'Dados = request("Dados")
'ArrayDados = Split(Dados, "@", -1, 1)

'obj = CStr(ArrayDados(0))
'i0 = ArrayDados(1)
'codOrc = ArrayDados(2)
'numLicit = ArrayDados(3)
'Unid = ArrayDados(4)
'idLicita = CInt(ArrayDados(5))

codorcamento = request("codorcamento")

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


CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(1),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(2),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(3),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(4),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(5),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(6),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(7),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(8),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(9),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(10),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(11),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(12),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(13),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(14),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(15),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(16),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(17),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(18),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(19),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(20),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(21),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(22),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(23),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(24),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(25),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(26),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(27),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(28),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(29),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(30),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(31),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,CHAR(127),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update ServicoEspecial set nome=REPLACE(nome,'@','') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(1),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(2),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(3),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(4),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(5),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(6),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(7),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(8),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(9),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(10),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(11),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(12),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(13),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(14),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(15),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(16),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(17),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(18),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(19),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(20),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(21),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(22),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(23),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(24),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(25),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(26),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(27),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(28),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(29),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(30),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(31),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,CHAR(127),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update Orcamento set Descricao=REPLACE(Descricao,'@','') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(1),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(2),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(3),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(4),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(5),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(6),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(7),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(8),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(9),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(10),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(11),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(12),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(13),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(14),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(15),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(16),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(17),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(18),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(19),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(20),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(21),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(22),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(23),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(24),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(25),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(26),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(27),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(28),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(29),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(30),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(31),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,CHAR(127),'') WHERE CodOrcamento=" & CodOrcamento)
CONN.Execute("update OrcamentoFrente set NomeFrente=REPLACE(NomeFrente,'@','') WHERE CodOrcamento=" & CodOrcamento)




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
if ((fs.FileExists("e:\Sistemas\SPOHANA\download\Pdf\REF_" & session("codusuario") & ".pdf")) = true) then
  fs.DeleteFile("e:\Sistemas\SPOHANA\download\Pdf\REF_" & session("codusuario") & ".pdf")
  'response.write("e:\Sistemas\SPO\download\Pdf\REF_" & session("codusuario") & ".pdf")
end if

'Espera de 1 segundo para a deleção do arquivo
delay(1)


'Utiliza o aplicativo para criar a planilha
Set wshShell = CreateObject ("WSCript.shell")

wshshell.run "e:\Sistemas\SPOHANA\ProgRelat\R.exe PLANSAB_REF " & codorcamento & " REF_" & session("codusuario") & " " & Request("tipo")

set wshshell = nothing

'Aguarda a criação da planilha
While ((fs.FileExists("e:\Sistemas\SPOHANA\download\Pdf\REF_" & session("codusuario") & ".pdf")) = false)
Wend

'Espera de 1 segundo para a criação do arquivo
delay(1)

set fs=nothing

'Redireciona para a planilha : Obs.: O parâmetro x só serve para atualizar, não pegando do cache
Response.Redirect("download/Pdf/REF_" & session("codusuario") & ".pdf?x=" & Now)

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