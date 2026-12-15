<%' criado por Andre Melim - Criar arquivo de Log para Planilhas %>

<%	

private sub foivoce(x)


if session("foivoce") <> CodOrcamento or x="E" or x="ASE" or x="ASoma" or x="T" or x="TC" then	


	select case x


	Case "I"

	Set RsFV=Server.CreateObject("ADODB.Recordset")
	Set RsFV=Conn.execute("select a.codorcamento,b.nome,b.matricula,a.dtcriacao from orcamento a, usuario b where a.codcriador=b.codusuario and a.codorcamento="&CodOrcamento)
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"


	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.CreateTextFile(arquivo,true)

	linha = "CRIACAO - "& RsFV("nome") &"("& trim(RsFV("matricula")) & ") - " & Day(RsFv("dtCriacao"))&"/"&Month(RsFv("dtCriacao"))&"/"&Year(RsFv("dtCriacao")) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=CodOrcamento
	
	RsFV.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsFV=nothing


	Case "Iimportar"

	Set RsFV=Server.CreateObject("ADODB.Recordset")
	Set RsFV=Conn.execute("select a.codorcamento,b.nome,b.matricula,a.dtcriacao from orcamento a, usuario b where a.codcriador=b.codusuario and a.codorcamento="&CodOrcamento)
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"


	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.CreateTextFile(arquivo,true)

	linha = "CRIACAO (Gerplan) - "& RsFV("nome") &"("& trim(RsFV("matricula")) & ") - " & Day(RsFv("dtCriacao"))&"/"&Month(RsFv("dtCriacao"))&"/"&Year(RsFv("dtCriacao")) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=CodOrcamento
	
	RsFV.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsFV=nothing


	Case "Iimportarproj"

	Set RsFV=Server.CreateObject("ADODB.Recordset")
	Set RsFV=Conn.execute("select a.codorcamento,b.nome,b.matricula,a.dtcriacao from orcamento a, usuario b where a.codcriador=b.codusuario and a.codorcamento="&CodOrcamento)
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"


	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.CreateTextFile(arquivo,true)

	linha = "CRIACAO (Projetista) - "& RsFV("nome") &"("& trim(RsFV("matricula")) & ") - " & Day(RsFv("dtCriacao"))&"/"&Month(RsFv("dtCriacao"))&"/"&Year(RsFv("dtCriacao")) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=CodOrcamento
	
	RsFV.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsFV=nothing
	
		
	Case "ICopiar"

	Set RsFV=Server.CreateObject("ADODB.Recordset")
	Set RsFV=Conn.execute("select a.codorcamento,b.nome,b.matricula,a.dtcriacao from orcamento a, usuario b where a.codcriador=b.codusuario and a.codorcamento="&CodOrcamentonew)
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamentonew&".txt"


	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.CreateTextFile(arquivo,true)

	linha = "CRIACAO (Copia de "&CodOrcamento&") - "& RsFV("nome") &"("& trim(RsFV("matricula")) & ") - " & Day(RsFv("dtCriacao"))&"/"&Month(RsFv("dtCriacao"))&"/"&Year(RsFv("dtCriacao")) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=CodOrcamentoNew
	
	RsFV.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsFV=nothing	


	Case "Ii0Nova"

	Set RsFV=Server.CreateObject("ADODB.Recordset")
	Set RsFV=Conn.execute("select a.codorcamento,b.nome,b.matricula,a.dtcriacao from orcamento a, usuario b where a.codcriador=b.codusuario and a.codorcamento="&CodOrcamentonew)
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamentonew&".txt"


	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.CreateTextFile(arquivo,true)

	linha = "CRIACAO (Atualizacao de I0 de "&CodOrcamento&") - "& RsFV("nome") &"("& trim(RsFV("matricula")) & ") - " & Day(RsFv("dtCriacao"))&"/"&Month(RsFv("dtCriacao"))&"/"&Year(RsFv("dtCriacao")) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=CodOrcamentoNew
	
	RsFV.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsFV=nothing
	


	Case "A"

	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"



	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "ALTERACAO (Planilha) - "& RsUs("nome") &"("& trim(RsUs("matricula")) & ") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=CodOrcamento

	RsUs.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsUs=nothing


	Case "Ai0"

	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"



	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "ALTERACAO (I0) - "& RsUs("nome") &"("& trim(RsUs("matricula")) & ") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	lista.writeline(linha)


	RsUs.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsUs=nothing


	Case "ASE"

	if session("FoiVoceSE") <> CodOrcamento then	

	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"



	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "ALTERACAO (Servicos Especiais) - "& RsUs("nome") &"("& trim(RsUs("matricula")) & ") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=""

	RsUs.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsUs=nothing
		
	session("FoiVoceSE")=CodOrcamento
	end if
	

	Case "ASoma"

	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"



	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "ALTERACAO (Somou Planilha "&CodOrcamentoSomado&") - "& RsUs("nome") &"("& trim(RsUs("matricula")) & ") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	lista.writeline(linha)

	session("foivoce")=""

	RsUs.Close
	lista.Close
	set lista=nothing
	set txt=nothing
	set RsUs=nothing


	Case "E"
	
	NomePlanilhaExcluida=" - Nome da Planilha : " & Request("NomePlanilhaExcluida")
	
	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	usuario=RsUs("nome") 
	matricula=trim(RsUs("matricula"))
	

	arquivo = "e:\tev\spo\foivoce\"&CodOrcamento&".txt"

	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "Excluido por "& usuario &"("& matricula & ") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()


	lista.writeline(linha)
	lista.writeline("----------------------------------------------------------------------------------------------------")	
	lista.writeline(NomePlanilhaExcluida)
	
	lista.Close()
	set lista = nothing

	arquivoN = "e:\tev\spo\foivoce\ex\"

'	txt.MoveFile arquivo,arquivoN
'	txt.DeleteFile arquivo
	
	session("foivoce")=""


'	lista.Close
	RsUs.Close	
	Set RsUs=nothing
'	set lista=nothing
	set txt=nothing


	Case "T"
	
	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	usuario1=RsUs("nome") 
	matricula1=trim(RsUs("matricula"))
	Set RsUs2=Conn.execute("select nome,matricula from usuario where matricula="& Request("usuario"))
	usuario2=RsUs2("nome") 
	matricula2=trim(RsUs2("matricula"))
	

	arquivo = "e:\tev\spo\foivoce\"&Request("CodOrcamento")&".txt"

	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "Transferida por "& usuario1 &"("& matricula1 & ") para "& usuario2 &"("& matricula2 &") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()

	lista.writeline(linha)

	lista.Close
	RsUs.Close	
	RsUs2.Close
	Set RsUs=nothing
	Set RsUs2=nothing
	set lista=nothing
	set txt=nothing


	Case "TC"

	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	usuario1=RsUs("nome") 
	matricula1=trim(RsUs("matricula"))
	Set RsUs2=Conn.execute("select nome,matricula from usuario where matricula='"& Request("usuario") & "'")
	usuario2=RsUs2("nome") 
	matricula2=trim(RsUs2("matricula"))


	arquivo = "e:\tev\spo\foivoce\"& CodOrcamentotc &".txt"

	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.createTextFile(arquivo,true)

	linha = "Criacao - copia ("& Request("CodOrcamento") &") de "& usuario1 &"("& matricula1 & ") para "& usuario2 &"("& matricula2 &") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()

	lista.writeline(linha)

	lista.Close
	RsUs.Close	
	RsUs2.Close
	Set RsUs=nothing
	Set RsUs2=nothing
	set lista=nothing
	set txt=nothing



	end select
END IF



end sub

%>