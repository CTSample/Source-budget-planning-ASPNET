<%' criado por Andre Melim - Criar arquivo de Log para Licitacoes %>

<%	

private sub foivoce_L(x)

	select case x


	case "I"
	
	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	usuario=RsUs("nome") 
	matricula=trim(RsUs("matricula"))
	

	arquivo = "e:\tev\spo\foivoce\"&Request("CodOrcamento")&".txt"

	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "Licitação numero "&Request("numero")&" (id: "& IdLic &") criada por " & usuario & "("& matricula &")- " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	
	lista.writeline("----------------------------------------------------------------------------------------------------")	
	lista.writeline(linha)
	
	
	lista.Close
	RsUs.Close	
	Set RsUs=nothing
	set lista=nothing
	set txt=nothing

	
	case "IL"
	
	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	usuario=RsUs("nome") 
	matricula=trim(RsUs("matricula"))	
	
	Set RsL=Server.CreateObject("ADODB.Recordset")
	Set RsL=Conn.execute("select codorcamento from sysorclicitacao where id="& Id_licitacao)
	
	Set RsLc=Server.CreateObject("ADODB.Recordset")
	Set RsLc=Conn.execute("select Nome_Fantasia from sysorclicitante where id="& CodLicitante)
	
	arquivo = "e:\tev\spo\foivoce\"& RsL("codorcamento") &".txt"

	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "Cadastro de Licitante ("& RsLc("Nome_Fantasia") &") por "& usuario &"("& matricula &") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	
	lista.writeline(linha)


	lista.Close
	RsUs.Close	
	RsL.Close
	RsLc.Close
	Set RsUs=nothing
	set lista=nothing
	set txt=nothing


	
	case "EL"
	
	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	usuario=RsUs("nome") 
	matricula=trim(RsUs("matricula"))	
	
	Set RsLc=Server.CreateObject("ADODB.Recordset")
	Set RsLc=Conn.execute("select Nome_Fantasia,id_licitacao from sysorclicitante where id="& Cod_Licitante)
	
	Set RsL=Server.CreateObject("ADODB.Recordset")
	Set RsL=Conn.execute("select codorcamento from sysorclicitacao where id="& RsLc("id_licitacao"))

	
	
	arquivo = "e:\tev\spo\foivoce\"& RsL("codorcamento") &".txt"

	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "Exclusão de Licitante ("& RsLc("Nome_Fantasia") &") por "& usuario &"("& matricula &") - " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	
	lista.writeline(linha)


	lista.Close
	RsUs.Close	
	RsLc.Close
	RsL.Close
	Set RsUs=nothing
	set lista=nothing
	set txt=nothing
	
	
	
	case "E"	

	Set RsUs=Server.CreateObject("ADODB.Recordset")
	Set RsUs=Conn.execute("select nome,matricula from usuario where codusuario="& session("CodUsuario"))
	usuario=RsUs("nome") 
	matricula=trim(RsUs("matricula"))
	

	arquivo = "e:\tev\spo\foivoce\"&CodOrcamentoL&".txt"

	set txt=server.CreateObject("Scripting.FileSystemObject")
	set lista=txt.OpenTextFile(arquivo,8,true)

	linha = "Licitação (id: "& idLic &") excluída por " & usuario & "("& matricula &")- " & Day(Now())&"/"&Month(Now())&"/"&Year(Now()) &" - "&Time()
	
	lista.writeline(linha)
	lista.writeline("----------------------------------------------------------------------------------------------------")		
	
	lista.Close
	RsUs.Close	
	Set RsUs=nothing
	set lista=nothing
	set txt=nothing

	


end select

end sub

%>