<!--#include virtual="spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="spohana/include/log_plan.inc"-->
<!--#include virtual="spohana/include/DBConnect.inc"-->

<% CodOrcamento = Request("CodOrcamento") %>
<% CodFrente = Request("CodFrente") %>
<% codservico = Request("codservico")%>
<% 
  CodSubFrente = Request("CodSubFrente") 
%>
<%' LimiteCodSubFrente = Request("LimiteCodSubFrente") %>
<% LimiteCodSubFrente = CodSubFrente+10000 %>
<% NomeSSubFrente = UCase(Request("NomeSSubFrente")) %>
<% CodSSubFrente = Request("CodSSubFrente") %>

<% Select Case UCase(Request("Tipo")) 
	 Case "I" 
		 'Esta pesquisa indentifica as possíveis subfrentes dentro de uma frente. 
		 SQL = "EXECUTE pesProxCodSubFrente " & CodOrcamento & "," & CodSubFrente & "," & LimiteCodSubFrente 
		 Set RS = CONN.Execute(SQL) 
		 'Se esta condição for verdadeira, ainda não existem sub-frentes para a frente.                 
		 If len(RS("ProxCodSubFrente")) = 1 Then                                                        
    			 'Este bloco de código é o responsável pela inclusão da primeira sub-frente 
    			  If len(CodSubFrente) = 7 Then
    			  'If left(CodSubFrente,1) = 0 Then
    				   ProxCodSSubFrente = Left(CodSubFrente,4) & "100"
    			  Else 
    				   ProxCodSSubFrente = Left(CodSubFrente,5) & "100"
    			  End If
		 Else 
    			 'Este bloco de código é o responsável pela inclusão das demais sub-frentes. 
    			 'É feita uma verificação para identificar se não já não existem as 99 sub-frentes 
    			 'que são permitidas.                                                        
    			 If len(RS("ProxCodSubFrente")) = 7 Then 
      				If Mid(RS("ProxCodSubFrente"),4,2) < 99 Then 
      					If Mid(RS("ProxCodSubFrente"),4,2) < 9 Then 
      						ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),4) & (CInt(Mid(RS("ProxCodSubFrente"),5,1)) + 1) & "00" 
      					Else 
      						ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),3) & (CInt(Mid(RS("ProxCodSubFrente"),4,2)) + 1) & "00" 
      					End If 
      				Else 
      					Resposta = "M" 
      				End If 
      			Else 
      				If Mid(RS("ProxCodSubFrente"),5,2) < 99 Then 
      					If Mid(RS("ProxCodSubFrente"),5,2) < 9 Then 
      						ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),5) & (CInt(Mid(RS("ProxCodSubFrente"),6,1)) + 1) & "00" 
      					Else 
      						ProxCodSSubFrente = Left(RS("ProxCodSubFrente"),4) & (CInt(Mid(RS("ProxCodSubFrente"),5,2)) + 1) & "00" 
      					End If 
      				Else 
      					Resposta = "M" 
      				End If 
      			End If 
		 End If %>
		
		
		
		<% SQL2 = "EXECUTE pesExisteGrupo_SubGrupoHana " & CodOrcamento & ",'" & Left(CodSubFrente,4) & "'" & ",'"& codservico &"', 4" %>
		<% Set RS2 = CONN.Execute(SQL2) %>
		<% If RS2.EOF Then %>
			<% 'Se a resposta for diferente de M, está tudo ok e será realizada a inclusão. %>
			<% 'Caso contrário, uma mensagem de alerta será exibida. %>
			<% If Resposta <> "M" Then %>
				<% SQL = "EXECUTE insOrcamentoFrente "&ProxCodSSubFrente&","&CodOrcamento+",'"&Replace(NomeSSubFrente,"'","''")+"','"+codservico+"'" %>
				<% CONN.Execute(SQL) %>
				
				
				<%
				  'Atualiza o Grupo de Mercadorias de acordo com a Frente**********************************
				  'SQL = "UPDATE OrcamentoFrente SET GrpMercad="& len(CodSubFrente) &" where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSSubFrente
				  'CONN.Execute(SQL)
				  'if Len(ProxCodSSubFrente) = 7 then
				  If left(CodSubFrente,1) = 0 Then
                     codfrente = CINT(left(CodSubFrente,4))
                     SQL = "UPDATE OrcamentoFrente SET dtGM=GetDate(),userGM="& session("codusuario") &",GrpMercad=(select GrpMercad from OrcamentoFrente where  codorcamento=" & codorcamento & " and codfrente like '"& codfrente &"%0000' and len(codfrente)=7) where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSSubFrente
                  else
                     codfrente = CINT(left(ProxCodSSubFrente,4))
                     SQL = "UPDATE OrcamentoFrente SET dtGM=GetDate(),userGM="& session("codusuario") &",GrpMercad=(select GrpMercad from OrcamentoFrente where  codorcamento=" & codorcamento & " and codfrente like '"& codfrente &"%0000' and len(codfrente)=8) where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSSubFrente
                  end if 
          
          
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



