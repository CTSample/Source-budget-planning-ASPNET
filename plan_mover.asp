<!--#include file="include/DBConnect.inc"-->

<%Server.ScriptTimeout=1000%>

<% 	CodOrcamento	= Request("co")
	Origem	= Request("Origem")
	Destino	= Request("Destino")
	ServOrigem = Trim(Request("ServOrigem"))
	Vazio = True
	Consultar = false
%>

<%If (ServOrigem <> "") then

	If (Right(ServOrigem,4) = "0000") And (Left(Origem,Len(Origem)-6) <> Left(Destino,Len(Destino)-6)) Then

		set Rs=conn.Execute("select codservico from orcamentofrente where codorcamento="& CodOrcamento &" and codfrente like '"& CInt(Left(Destino,Len(Destino)-6)) &"__0000' and codservico = '" & ServOrigem &"'")

		Consultar = true

	End If
	
	If (Right(ServOrigem,2) = "00") And (Right(ServOrigem,4) <> "0000") And (Left(Origem,Len(Origem)-4) <> Left(Destino,Len(Destino)-4)) Then

		set Rs=conn.Execute("select codservico from orcamentofrente where codorcamento="& CodOrcamento &" and codfrente like '"& CInt(Left(Destino,Len(Destino)-4)) &"__00' and codservico = '" & ServOrigem &"'")

		Consultar = true

	End if
			
	If (Right(ServOrigem,2) <> "00") And (Left(Origem,Len(Origem)-2) <> Left(Destino,Len(Destino)-2)) Then

		set Rs=conn.Execute("select codservico from frenteservico where codorcamento="& CodOrcamento &" and codfrente="& CInt(Left(Destino,Len(Destino)-2)) &"00 and codservico='" & ServOrigem & "'")

		Consultar = true
	
	End If
	

	If Consultar Then
	
		If RS.eof then%>
			<%Vazio = true%>
		<%else%>
			  <%Vazio = false%>
			
  			<%If Right(ServOrigem,2) = "00" Then
  				  Response.write("Já existe este grupo/subgrupo no destino.")
  			Else
  				  Response.write("Já existe este serviço no grupo/subgrupo de destino.")
  			End if%>
  			
		<%End if%>

		<%Set Rs=nothing%>

	<%End if%>

<%End if%>

<%If Vazio then%>
	<%'On Error Resume Next%>

		<% CONN.BeginTrans %>
		<% CONN.Execute("EXECUTE planMover "& Origem & "," & Destino & "," & CodOrcamento) %>

		<% If CONN.Errors.Count = 0 Then %>
			<% CONN.CommitTrans %>
			
		<% Else %>

			<% CONN.RollbackTrans %>
			<table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
				<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
					<td bordercolor="#330099" align="center">
						<b>Ocorreu um erro ao efetuar a movimentação.</b>
					</td>
				</tr>
			</table>

			<br><br>

			<!--------     <a href="plan_planilha3.asp?codorcamento=<%=codorcamento&Session("FiltroPlan")%>"><img src="img\btvoltar.gif" border="0"></a>  ---------->

		<% End If %>

		<% 'CONN.EndTrans %>

		<% CONN.Close %>

<%End if%>

