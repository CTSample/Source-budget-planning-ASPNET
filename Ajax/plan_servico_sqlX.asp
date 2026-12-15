<!--#include virtual="spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="spohana/include/DBConnect.inc"-->
<!--#include virtual="spohana/include/Log_plan.inc"-->

<%
 
 CodOrcamento	= Request("CodOrcamento") 
 CodFrente	= Request("CodFrente") 
 CodServico	= Request("CodServico") 
 UNM	= Request("unid") 
 LC116 = Request("LC116")
 NBS = Request("NBS")
 
 if UNM = "GB" then 
    Coeficiente	= 1
 else 
    Coeficiente	= 0 
 end if
 
 CodUN		= Session("codUN") 

 Select Case UCase(Request("Tipo")) 
 Case "I"
   
%>
   
<!------------------------------------------------------------------------------------------------------------------>
  
<% Function IncluirServico(CodServicoSub, CoeficienteSub, LC116, NBS) %>
    <% SQL = "EXECUTE pesOrcamento " & CodOrcamento %>
    		<% Set RS = CONN.Execute(SQL) %>
    		<% DataI0 = RS("DataI0") %>
    		<% RS.Close %>
    		    
				<% PrecoUnitario = "" %>
		
				<% 'Pesquisa pelo preco do servico no cadastro de servicos "normais" %>		
				<% 'SQL = "EXECUTE pesPrecoUnitarioServico " & CodUN & "," & Session("coddiret") & ",'" & DataI0 & "','" & CodServicoSub & "'" %>
                <% SQL = "EXECUTE pesPrecoUnitarioServicoHana '" & DataI0 & "'," & CodServicoSub %>
				<% Set RS = CONN.Execute(SQL) %>
				<% If not RS.EOF Then %>
					<% PrecoUnitario = RS("PrecoUnitario") %>
				<% End If %>
				<% RS.Close %>
		
				<% 'Caso nao tenha encontrado o preco do servico, procura para ver se e um especial %>
				<% If PrecoUnitario = "" Then %>
					<% SQL = "EXECUTE pesExisteServicoEspecialHana " & CodServicoSub & "," & CodOrcamento %>
					<% Set RS = CONN.Execute(SQL) %>
					<% If not RS.EOF Then %>
						<% PrecoUnitario = RS("PrecoUnitario") %>
					<% End If %>
					<% RS.Close %>
				<% End If %>
				
				<% 'Caso nao tenha encontrado preco, executa a pesquisa pra ver se o servico existe %>
				<% If PrecoUnitario = "" Then %>
					<% SQL = "EXECUTE pesServico2 '" & CodServicoSub & "'" %>
					<% Set RS = CONN.Execute(SQL) %>
					<% If not RS.EOF Then %>
						<% 'Nao existe valor para o servico %>
						<% Resposta =  "V" %>
					<% Else %>
						<% 'O servico não existe %>
						<% Resposta = CodServicoSub %>
					<% End If %>
					<% RS.Close %>
				<% End If %>
					
				
				<% If PrecoUnitario <> "" Then 
    					 SQL = "EXECUTE pesExisteFrenteServicoHana " & CodFrente & "," & CodOrcamento & "," & CodServicoSub & "," & CodUN 
    					 Set RS = CONN.Execute(SQL) 
    					 If RS.EOF Then 
        						 RS.Close 
                		
                		'counter - contador de itens da frente de servico para inclusao
                		set rscount=conn.Execute("select max(counter) as counter from frenteservico where codfrente=" & CodFrente & " and CodOrcamento=" & CodOrcamento)
                		if IsNull(rscount("counter")) then
                		    Contar=1
                		else
                		    Contar=rscount("counter")+1
                		end if   
                		rscount.close
                		
                		
        						if CInt(Contar) <= 99 then
        						     'LC116 = "X"
                                     'NBS = "Y"
                                     
        							 'SQL = "EXECUTE insFrenteServico " & CodFrente & "," & CodOrcamento & ",'" & CodServicoSub & "'," & CodUN & "," & CoeficienteSub &"," & Contar 
                                     'SQL = "EXECUTE insFrenteServicoHana " & CodFrente & "," & CodOrcamento & ",'" & CodServicoSub & "'," & CodUN & "," & CoeficienteSub &"," & Contar &",'" & LC116 &"','" & NBS & "'" 
                                     SQL = "EXECUTE insFrenteServicoHana " & CodFrente & "," & CodOrcamento & "," & CodServicoSub & "," & CodUN & "," & CoeficienteSub &"," & Contar
        							 CONN.Execute(SQL) 
        														
        						'FoiVoce("A")
        							
        							 Resposta = "I" 
        							
        						else
        							Resposta = "M"	
        						 end if
    						
    					 Else 
          						 'O serviço informado já foi cadastrado para a frente/orçamento/UN informados 
          						 Resposta = "X" 
    					 End If 
				 End If 
				
	     IncluirServico = Resposta
	
End Function%>

<!------------------------------------------------------------------------------------------------------------------>

<%ServJaCad = ""%>

<%	if request.ServerVariables("REQUEST_METHOD") = "POST" then

		For Each X IN Request.Form
			if Len(X) = 6 then
				if Request.Form(X) <> "" then
					Resposta = IncluirServico(X, Replace(Request.Form(X),",","."))
					if Resposta = "X" then
						if ServJaCad = "" then
							ServJaCad = X
						else
							ServJaCad = ServJaCad + ", " + X
						end if
					end if
				end if
			end if
		Next
		
	else

		Resposta = IncluirServico(CodServico,Coeficiente, LC116, NBS)
	
	end if
%>

<table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
<td bordercolor="#330099" align="center">
<b>
<%
if ServJaCad <> "" then
	Response.Write("Os serviços ("& ServJaCad &") já estão cadastrados!")
end if
%>
</b>
</td>
</tr>
</table>

<!------------------------------------------------------------------------------------------------------------------>

	<% Case "A" %>

		<% 'Altera o coeficiente do serviço %>
		<% SQL = "EXECUTE altFrenteServico " & CodFrente & "," & CodOrcamento & ",'" & CodServico & "'," & CodUN & "," & Coeficiente %>
		<% CONN.Execute(SQL) %>
		
	<%'FoiVoce("A")%>
	
		<% Resposta = "A" %>
		
<!------------------------------------------------------------------------------------------------------------------>

	<% Case "E" %>
<%
'alterar contador qdo excluir servico
set rscount=conn.Execute("select counter from frenteservico where codorcamento="& CodOrcamento &" and codfrente="& CodFrente &" and codservico='"& CodServico&"'")
contar=rscount("counter")
do while not rscount.eof
conn.Execute("update frenteservico set counter=counter-1 where codorcamento="& CodOrcamento &" and codfrente="& CodFrente &" and counter>"&contar)
rscount.movenext
loop
rscount.close
%>
		<% 'Exclui servico de uma frente %>
		<% SQL = "EXECUTE excFrenteServico " & CodFrente & "," & CodOrcamento & ",'" & CodServico & "'," & CodUN %>
		<% CONN.Execute(SQL) %>
		
	<%'FoiVoce("A")%>
		
		<% Resposta = "E" %>

<% End Select %>

<% CONN.Close %>

<% Controle	= Resposta %>
<% if Controle = "X" then %>
	<% Controle = "O serviço informado já está cadastrado!!!" %>
<%' End If %>
<%elseif Controle = "V" then %>
	<% Controle = "Não existem preços para o i0 desta planilha !!! " %>
<%elseif Controle = "M" then%>
	<% Controle = "Para incluir novos serviços crie outro Grupo/Subgrupo!" %>
<% else%>
	<% Controle = "" %>
<% end if %>

<% If Len(Controle) = 6 Then %>
	<table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
		<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
			<td bordercolor="#330099" align="center">
				<b>
				<a href="orc_servicoespecial_alt.asp?CodServico=<% =Controle & "&CodOrcamento=" & CodOrcamento & "&CodFrente=" & CodFrente %>">
				<%Session("VoltarPlan") = Request.ServerVariables("HTTP_REFERER")%>
				Esse serviço não está cadastrado. Clique aqui para cadastrá-lo</a></b>
			</td>
		</tr>
	</table>
<% Else %>
	<table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
		<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
			<td bordercolor="#330099" align="center">
				<b><% =Controle %></b>
			</td>
		</tr>
	</table>
	<% End If %>

<%if (Controle = "") and (ServJaCad = "") then 
	If request("Origem") = "Depura" then
		Response.Redirect "../orc_cons.asp?CodOrcamento=" & CodOrcamento
	Else
		Response.Redirect "../plan_planilha3.asp?CodOrcamento=" & CodOrcamento& Session("FiltroPlan") & "&x=0#" & String(8-Len(CodFrente),"0")&CodFrente
	End if
else
%>
	<p>
		<a href="<%="plan_planilha2.asp?codorcamento=" & CodOrcamento & Session("FiltroPlan") & "&x=0#" & String(8-Len(CodFrente),"0")&CodFrente%>"><img src="img\btvoltar.gif" border="0"></a>
	</p>

<%
end if%>