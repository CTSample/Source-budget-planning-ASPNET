<!--#include virtual="spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="spohana/include/log_plan.inc" -->
<!--#include virtual="spohana/include/DBConnect.inc"-->
<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: 
  '	Data......: 
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Inclusão, alteração e exclusão de sub-frentes de serviço
  '------------------------------------------------------------------------------------------------%>

<% CodOrcamento = Request("CodOrcamento") %>
<% CodFrente = Request("CodFrente") %>
<% codservico = Request("codservico")%>
<%' LimiteCodFrente = Request("LimiteCodFrente") %>
<% LimiteCodFrente = CodFrente+1000000 %>
<% NomeSubFrente = UCase(Request("NomeSubFrente")) %>

<% 'CodSubFrente = Request("CodSubFrente") %>
<% 'CodLimiteSubFrente = CDbl(CodSubFrente) + 10000 %>

<% Select Case UCase(Request("Tipo")) %>
	<% Case "I" %>
		<% 'Esta pesquisa indentifica as possíveis subfrentes dentro de uma frente. %>
		<% SQL = "EXECUTE pesProxCodSubFrente " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente %>
		<% Set RS = CONN.Execute(SQL) %>

		<% 'Se esta condição for verdadeira, ainda não existem sub-frentes para a frente. %>
		<% If len(RS("ProxCodSubFrente")) = 1 Then %>
    			<% 'Este bloco de código é o responsável pela inclusão da primeira sub-frente %>
    			<% If len(CodFrente) = 7 Then %>
    				  <% ProxCodSubFrente = Left(CodFrente,2) & "10000" %>
    			<% Else %>
    				  <% ProxCodSubFrente = Left(CodFrente,3) & "10000" %>
    			<% End If %>
		<% Else %>
			    <% 'Este bloco de código é o responsável pela inclusão das demais sub-frentes. %>
    			<% 'É feita uma verificação para identificar se não já não existem as 99 sub-frentes %>
    			<% 'que são permitidas. %>
    			<% If len(RS("ProxCodSubFrente")) = 7 Then %>
    				<% If Mid(RS("ProxCodSubFrente"),2,2) < 99 Then %>
    					<% If Mid(RS("ProxCodSubFrente"),2,2) < 9 Then %>
    						<% ProxCodSubFrente = Left(RS("ProxCodSubFrente"),2) & (CInt(Mid(RS("ProxCodSubFrente"),3,1)) + 1) & "0000" %>
    					<% Else %>
    						<% ProxCodSubFrente = Left(RS("ProxCodSubFrente"),1) & (CInt(Mid(RS("ProxCodSubFrente"),2,2)) + 1) & "0000" %>
    					<% End If %>
    				<% Else %>
    					<% Resposta = "M" %>
    				<% End If %>
    			<% Else %>
    				<% If Mid(RS("ProxCodSubFrente"),3,2) < 99 Then %>
    					<% If Mid(RS("ProxCodSubFrente"),3,2) < 9 Then %>
    						<% ProxCodSubFrente = Left(RS("ProxCodSubFrente"),3) & (CInt(Mid(RS("ProxCodSubFrente"),4,1)) + 1) & "0000" %>
    					<% Else %>
    						<% ProxCodSubFrente = Left(RS("ProxCodSubFrente"),2) & (CInt(Mid(RS("ProxCodSubFrente"),3,2)) + 1) & "0000" %>
    					<% End If %>
    				<% Else %>
    					<% Resposta = "M" %>
    				<% End If %>
    			<% End If %>
		<% End If %>
		
		<% SQL2 = "EXECUTE pesExisteGrupo_SubGrupoHana " & CodOrcamento & ",'" & Left(CodFrente,2) & "'" & ",'"& codservico &"', 2" %>
		<% Set RS2 = CONN.Execute(SQL2) %>
		<% If RS2.EOF Then %>
			<% 'Se a resposta for diferente de M, está tudo ok e será realizada a inclusão. %>
			<% 'Caso contrário, uma mensagem de alerta será exibida. %>
			<% If Resposta <> "M" Then %>
				<% SQL = "EXECUTE insOrcamentoFrente "&ProxCodSubFrente&","&CodOrcamento+",'"&Replace(NomeSubFrente,"'","''")+"','"+codservico+"'" %>	
				<% CONN.Execute(SQL) %>
				
				
				<%
				  'Atualiza o Grupo de Mercadorias de acordo com a Frente**********************************
				  'SQL = "UPDATE OrcamentoFrente SET GrpMercad="& len(CodSubFrente) &" where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSSubFrente
				  'CONN.Execute(SQL)
				  'if Len(ProxCodSSubFrente) = 7 then
				  'If left(CodFrente,1) = 0 Then
             codfrente = CINT(left(CodFrente,2))
             SQL = "UPDATE OrcamentoFrente SET dtGM=GetDate(),userGM="& session("codusuario") &",GrpMercad=(select GrpMercad from OrcamentoFrente where  codorcamento=" & codorcamento & " and codfrente = '"& codfrente &"000000' and len(codfrente)=7) where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSubFrente
          'else
          ''   codfrente = CINT(left(ProxCodSubFrente,2))
          ''   SQL = "UPDATE OrcamentoFrente SET GrpMercad=(select GrpMercad from OrcamentoFrente where  codorcamento=" & codorcamento & " and codfrente = '"& codfrente &"000000' and len(codfrente)=8) where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSubFrente
          'end if 
          
          CONN.Execute(SQL)
          '****************************************************************************************
        %>
        
        
				
			<%'FoiVoce("A")%>
				<% Resposta = "I" %>
			<% End If %>
		<%Else%>                       
			<% Resposta = "X" %>
		<%End If%>         
	

<% End Select %>


  
  <% CONN.Close %>

	<%' Response.Redirect "plan_planilha2.asp?CodOrcamento=" & CodOrcamento & Session("FiltroPlan") & "&x=0#" & String(8-Len(CodFrente),"0")&CodFrente%>

