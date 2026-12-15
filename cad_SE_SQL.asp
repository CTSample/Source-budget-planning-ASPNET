<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: 
  '	Data......: 
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: 
  '------------------------------------------------------------------------------------------------
  
SGServ = Request("SGServ")
descrCurta = Request("descrCurta")
descrLonga = Request("descrLonga")
unimed = Request("unimed") 
codUsuario = session("codusuario")
TS = Request("TS")
TSG = Request("TSG")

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

<%
Set rsVerifica = Conn.execute("select codservico from banco.dbo.Servicos where DescrCompleta = '"& descrLonga &"' and DescrSiiS='"& descrCurta &"' and CodUnidadeMedida=" & unimed)

cad=""
if rsVerifica.eof then
    cad="OK"
else
    cad=rsVerifica("codservico")
end if

if cad="OK" then
    SQL = "cadastro_ServEspecial " & SGServ &",'"& Trim(descrCurta) &"','"& Trim(descrLonga) &"',"& unimed &","& codUsuario
    CONN.Execute(SQL)
end if    

'Aguarda 2 segundos 
delay(2)

CONN.Close

response.redirect("cad_SE.asp?TSG="& TSG &"&TS=" & TS & "&cad=" & cad)
%>

<script>
//window.opener.location.reload(false);
//window.close();
</script>

</body>
<html>


