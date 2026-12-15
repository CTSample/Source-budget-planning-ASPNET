<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/log_plan.inc"-->
<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: William Júnior Caetano
  '	Data......: 23/04/1999
  '	Atualizado: 05/01/2000
  '	Por.......: William Júnior Caetano
  '	Descrição.: Inclusão, alteração e exclusão de sub-frentes de serviço
  '------------------------------------------------------------------------------------------------%>

<!--#include file="include/DBConnect.inc"-->

<% CodOrcamento = Request("CodOrcamento") %>
<% CodFrente = Request("CodFrente") %>
<% codservico = Request("codservico")%>
<% CodSubFrente = Request("CodSubFrente") %>
<% LimiteCodSubFrente = Request("LimiteCodSubFrente") %>
<% NomeSSubFrente = UCase(Request("NomeSSubFrente")) %>
<% CodSSubFrente = Request("CodSSubFrente") %>

<% Select Case UCase(Request("Tipo")) %>
	<% Case "I" %>
		<% 'Esta pesquisa indentifica as possíveis subfrentes dentro de uma frente. %>
		<% SQL = "EXECUTE pesProxCodSubFrente " & CodOrcamento & "," & CodSubFrente & "," & LimiteCodSubFrente %>
		<% Set RS = CONN.Execute(SQL) %>
		<% 'Se esta condição for verdadeira, ainda não existem sub-frentes para a frente. %>
		<% If len(RS("ProxCodSubFrente")) = 1 Then %>
			<% 'Este bloco de código é o responsável pela inclusão da primeira sub-frente %>
			<% If len(CodSubFrente) = 7 Then %>
				<% ProxCodSSubFrente = Left(CodSubFrente,4) & "100" %>
			<% Else %>
				<% ProxCodSSubFrente = Left(CodSubFrente,5) & "100" %>
			<% End If %>
		<% Else %>
			<% 'Este bloco de código é o responsável pela inclusão das demais sub-frentes. %>
			<% 'É feita uma verificação para identificar se não já não existem as 99 sub-frentes %>
			<% 'que são permitidas. %>
			<% If len(RS("ProxCodSubFrente")) = 7 Then %>
				<% If Mid(RS("ProxCodSubFrente"),4,2) < 99 Then %>
					<% If Mid(RS("ProxCodSubFrente"),4,2) < 9 Then %>
						<% ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),4) & (CInt(Mid(RS("ProxCodSubFrente"),5,1)) + 1) & "00" %>
					<% Else %>
						<% ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),3) & (CInt(Mid(RS("ProxCodSubFrente"),4,2)) + 1) & "00" %>
					<% End If %>
				<% Else %>
					<% Resposta = "M" %>
				<% End If %>
			<% Else %>
				<% If Mid(RS("ProxCodSubFrente"),5,2) < 99 Then %>
					<% If Mid(RS("ProxCodSubFrente"),5,2) < 9 Then %>
						<% ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),5) & (CInt(Mid(RS("ProxCodSubFrente"),6,1)) + 1) & "00" %>
					<% Else %>
						<% ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),4) & (CInt(Mid(RS("ProxCodSubFrente"),5,2)) + 1) & "00" %>
					<% End If %>
				<% Else %>
					<% Resposta = "M" %>
				<% End If %>
			<% End If %>
		<% End If %>
		
		
		
		<% SQL2 = "EXECUTE pesExisteGrupo_SubGrupo " & CodOrcamento & ",'" & Left(CodSubFrente,4) & "'" & ",'"& codservico &"', 4" %>
		<% Set RS2 = CONN.Execute(SQL2) %>
		<% If RS2.EOF Then %>
			<% 'Se a resposta for diferente de M, está tudo ok e será realizada a inclusão. %>
			<% 'Caso contrário, uma mensagem de alerta será exibida. %>
			<% If Resposta <> "M" Then %>
				<% SQL = "EXECUTE insOrcamentoFrente "&ProxCodSSubFrente&","&CodOrcamento+",'"&Replace(NomeSSubFrente,"'","''")+"','"+codservico+"'" %>
				<% CONN.Execute(SQL) %>
			<%'FoiVoce("A")%>
				<% Resposta = "I" %>
			<% End If %>
		<%Else%>
			<% Resposta = "X" %>
		<%End If%>
		
		
	<% Case "A" %>
		<% SQL = "EXECUTE altOrcamentoFrente " & CodOrcamento &  "," & CodSSubFrente & ",'" & Replace(NomeSSubFrente,"'","''") & "'" %>
		<% CONN.Execute(SQL) %>
	<%'FoiVoce("A")%>
		<% Resposta = "A" %>

	<% Case "E" %>

		<% On Error Resume Next %>
		
		<% CONN.BeginTrans %>

		<% 'Executa a exclusão dos serviços da frente %>
		<% SQL = "EXECUTE excServicosFrente " & CodOrcamento & "," & CodSSubFrente %>
		<% CONN.Execute(SQL) %>
		<% 'Se for > 0 houve problema %>
		<% If CONN.Errors.Count = 0 Then %>
			<% 'Executa a exclusão de uma determinada frente %>
			<% SQL = "EXECUTE excSSubFrente " & CodOrcamento & "," & CodSSubFrente %>
			<% CONN.Execute(SQL) %>
			<% If CONN.Errors.Count = 0 Then %>
				<% 'Atualiza os codigos seguintes ao que foi excluído %>
				<% Diferenca = 100 %>
				<% SQL = "EXECUTE altOrcamentoSubGrupo " & CodOrcamento & "," & CodSubFrente & "," & LimiteCodSubFrente & "," & CodSSubFrente & "," & Diferenca %>
				<% CONN.Execute(SQL) %>
				<% If CONN.Errors.Count = 0 Then %>
					<% CONN.CommitTrans %>
					
				<%'FoiVoce("A")%>
					
					<% Resposta = "E" %>
				<% Else %>
					<% CONN.RollbackTrans %>
					<% Resposta = "P" %>
				<% End If %>
			<% Else %>
				<% CONN.RollbackTrans %>
				<% Resposta = "P" %>
			<% End If %>
		<% Else %>
			<% CONN.RollbackTrans %>
			<% Resposta = "P" %>
		<% End If %>
		
<% End Select %>


<% if Resposta = "X" then%>
	<table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
		<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
			<td bordercolor="#330099" align="center">
				<b><% ="O Subgrupo selecionado já está cadastrado!" %></b>
			</td>
		</tr>
	</table>
	<p>
		<a href="<%="plan_planilha2.asp?codorcamento=" & CodOrcamento & Session("FiltroPlan") & "&x=0#" & String(8-Len(CodFrente),"0")&CodFrente%>"><img src="img\btvoltar.gif" border="0"></a>
	</p>
	
	<% CONN.Close %>
	
<%else%>

  <!--Carrega o combo do filtro da planilha------------------------------------>
    <%if Instr(1, Session("FiltroPlan"), "combofiltro=true") <> 0 then%>
			<% Session("Filtro") = "" %>
			<% SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente from frenteservico fs where (right(codfrente,2) <> '00') and (fs.codorcamento = " & CodOrcamento & ") UNION select Cast((CASE WHEN LEN(codfrente) < 8 THEN '0' ELSE '' END + Cast(codfrente as varchar(8))) as varchar(8)) as codfrente from orcamentofrente where codorcamento = " & CodOrcamento & " order by codfrente" %>
			<% Set RSFiltro = CONN.Execute(SQL) %>
			<%do while not RSFiltro.eof%>
          <% Session("Filtro") = Session("Filtro") & RSFiltro("codfrente") & "#" %>					
			<%RSFiltro.movenext%>
			<%loop%>
			<%RSFiltro.close%>
		<%end if%>
  <!--------------------------------------------------------------------------->
  
  <% CONN.Close %>

	<% Response.Redirect "plan_planilha3.asp?CodOrcamento=" & CodOrcamento & Session("FiltroPlan") & "&x=0#" & String(8-Len(CodSubFrente),"0")&CodSubFrente%>
<%end if%>
