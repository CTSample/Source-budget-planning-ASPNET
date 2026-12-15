<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/Log_plan.inc" -->
<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: William Júnior Caetano
  '	Data......: 22/04/1999
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Inclusão, alteração e exclusão de frentes de serviço
  '------------------------------------------------------------------------------------------------%>

<!--#include file="include/DBConnect.inc"-->

<% CodOrcamento = Request("CodOrcamento") %>
<% NomeFrente = UCase(Replace(Request("NomeFrente"),"'","''")) %>
<% CodFrente = Request("CodFrente") %>
<% '----------------------------LimiteCodFrente = CDbl(CodFrente) + 1000000 %>
<% 'LimiteCodFrente = CDbl(CodFrente) + 10000000000 %>

<% Select Case UCase(Request("Tipo")) %>

	<% Case "I" %>
		<% 'Seleciona a ultima frente de servico dentro de um determinado orçamento %>
		<% SQL = "EXECUTE pesProxCodFrente " & CodOrcamento %>
		<% Set RS = CONN.Execute(SQL) %>
		<% 'Esta condição é verdadeira quando a primeira frente for incluída %>
		<% If len(RS("ProxCodFrente")) = 1 Then %>
      			<% '----------------------------ProxCodFrente = 1000000 %>
            <% ProxCodFrente = 1000000 %>
		<% Else %>
      			<% 'Se estiver nesta condição, não é a inclusão da primeira frente para o serviço, %>
      			<% 'então, será verificado se o código tem 7 posições (até frente 9), se for %>
      			<% 'ou não, soma 1 e acrescenta a quantidade de zeros necessários. %>
      			<% 'O truncamento é feito pq pode retornar um código "02020100" e para código de %>
      			<% 'frente deve, com excessão dos 2 primeiros dígitos, terminar em zeros %>
      			<% 'Se o próximo código for > que 99, um erro será exibido. %>
      			<% If len(RS("ProxCodFrente")) = 7 Then %>
            <% '----------------------------If len(RS("ProxCodFrente")) = 10 Then %>
            			<% ProxCodFrente = (CInt(Left(RS("ProxCodFrente"),1)) + 1) & "000000" %>
                  <% '----------------------------ProxCodFrente = (CInt(Left(RS("ProxCodFrente"),1)) + 1) & "000000000" %>
            <% '----------------------------ElseIf len(RS("ProxCodFrente")) = 11 Then %>
            			<% '----------------------------ProxCodFrente = (CInt(Left(RS("ProxCodFrente"),1)) + 1) & "000000" %>
                  <% '----------------------------ProxCodFrente = (CInt(Left(RS("ProxCodFrente"),2)) + 1) & "000000000" %>
      			<% Else %>
          				<% If Left(RS("ProxCodFrente"),2) < 99 Then %>
                  <% '----------------------------If Left(RS("ProxCodFrente"),3) < 999 Then %>
              					<% ProxCodFrente = (CInt(Left(RS("ProxCodFrente"),2)) + 1) & "000000" %>
                        <% '----------------------------ProxCodFrente = (CInt(Left(RS("ProxCodFrente"),3)) + 1) & "000000000" %>
          				<% Else %>
          					    <% Resposta = "M" %>
          				<% End If %>
      			<% End If %>
		<% End If %> 
    
		<% If Resposta <> "M" Then %>
			<% SQL = "EXECUTE insOrcamentoFrente "&ProxCodFrente&","&CodOrcamento+",'"&NomeFrente+"'" %>
			<% CONN.Execute(SQL) %>
			<%'FoiVoce("A")%>
			<% Resposta = "I" %>
		<% End If %>


    
	<% Case "A" %>
		<% SQL = "EXECUTE altOrcamentoFrente " & CodOrcamento &  "," & CodFrente & ",'" & NomeFrente & "'" %>
		<% CONN.Execute(SQL) %>
		<%'FoiVoce("A")%>
		<% Resposta = "A" %>
    
    

	<% Case "E" %>
	
		<% On Error Resume Next %>

		<% CONN.BeginTrans %>

		<% 'Executa a exclusão da frente informada e das sub relacionadas %>
		<% SQL = "EXECUTE excOrcamentosFrentes " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente %>
		<% CONN.Execute(SQL) %>
		<% 'Se for > 0 houve problema %>
		<% If CONN.Errors.Count = 0 Then %>
			<% 'Executa a exclusão dos serviços de uma determinada frente %>
			<% SQL = "EXECUTE excServicosFrentes " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente %>
			<% CONN.Execute(SQL) %>
			<% If CONN.Errors.Count = 0 Then %>
				<% 'Atualiza os codigos seguintes ao que foi excluído %>
				<% Diferenca = 1000000 %>
				<% SQL = "EXECUTE altOrcamentoFrentes " & CodOrcamento & "," & CodFrente & "," & Diferenca %>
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

  <!--Carrega o combo do filtro da planilha------------------------------------>
    <%if Instr(1, Session("FiltroPlan"), "combofiltro=true") <> 0 then%>
			<% Session("Filtro") = "" %>
			<% SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente from frenteservico fs where (right(codfrente,2) <> '00') and (fs.codorcamento = " & CodOrcamento & ") UNION select Cast((CASE WHEN LEN(codfrente) < 12 THEN '0' ELSE '' END + Cast(codfrente as varchar(12))) as varchar(12)) as codfrente from orcamentofrente where codorcamento = " & CodOrcamento & " order by codfrente" 
         'SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 11 THEN '00' WHEN LEN(fs.codfrente) < 12 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 12 THEN '8' ELSE '9' END)) as varchar(9)) + CASE WHEN fs.counter < 100 THEN '00' ELSE CASE WHEN fs.counter < 10 THEN '0' ELSE '' END END + Cast(fs.counter as varchar(3))) as varchar(12)) as codfrente from frenteservico fs where (right(codfrente,3) <> '000') and (fs.codorcamento = " & CodOrcamento & ") UNION select Cast((CASE WHEN LEN(codfrente) < 11 THEN '00' WHEN LEN(codfrente) < 12 THEN '0' ELSE '' END + Cast(codfrente as varchar(12))) as varchar(12)) as codfrente from orcamentofrente where codorcamento = " & CodOrcamento & " order by codfrente"
      %>
			<% Set RSFiltro = CONN.Execute(SQL) %>
			<%do while not RSFiltro.eof%>
          <% Session("Filtro") = Session("Filtro") & RSFiltro("codfrente") & "#" %>					
			<%RSFiltro.movenext%>
			<%loop%>
			<%RSFiltro.close%>
		<%end if%>
  <!--------------------------------------------------------------------------->

<% CONN.Close %>

<% Response.Redirect "plan_planilha3.asp?CodOrcamento=" & CodOrcamento & Session("FiltroPlan") %>
