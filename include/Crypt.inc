<%
Function encripta(pwd)
    'Dim Temp As String
    'Dim PwdChr As Integer
    'Dim Chave As Integer
    Temp = ""
   'Chave = Int(Sqr(Len(pwd) * 81)) + 23
    Chave = 122	
    'response.write(Chave & "<br>")
    For PwdChr = 1 To Len(pwd)
       Temp = Temp & Chr(Asc(Mid(pwd, PwdChr, 1)) Xor Chave)
    Next
    encripta = Temp
	'response.write(Temp)
End Function
%>