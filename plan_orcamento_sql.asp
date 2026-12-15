
<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: William Júnior Caetano
  '	Data......: 19/04/1999
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Inclusão, alteração e exclusão de orçamento
  '------------------------------------------------------------------------------------------------%>

<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/log_plan.inc"-->
<%
 'Julio - 18/07/06------
 modo = Request("modo")
 IndAtualiz = Replace(Request("IndAtualiz"),",",".")
 '----------------------


 CodOrcamento = Request("CodOrcamento") 
 CodUN = Session("codUN") 
 CodTipoOrcamento = Request("CodTipoOrcamento") 
 CodNivelDificuldade = Request("NivelDificuldade") 
 codOrcAux = Request("codOrcAux")
 ID_Grupo = Request("ID_Grupo")
%>


<!--Julio - 03/10/06----------------------------------
 BLOQUEIO ACESSO NÃO AUTORIZADO-->
<%
if CodOrcamento = "" then
 CodOrcamentoTemp = 0
else
 CodOrcamentoTemp = CodOrcamento
end if

%>

<!--#include file="include/bloqueio.asp"-->

<!---------------------------------------------------->


<%if (modo = "importar") or (modo = "importarproj") then%>
	<% Descricao = "EXCLUA ESTA PLANILHA - ERRO NA IMPORTAÇÃO" %>
<%else%>
	<% Descricao = UCase(Request("Descricao")) %>
<%end if%>

<% CodUsuario = Session("codUsuario") %>
<% DataI0 = Request("DataI0") %>
<% DataI0 = Right(DataI0,4) & Left(DataI0,2) %>
<% Admin = Request("txtadm")%>
<% UnidAdm = Request("txtunidadm")%>
<% Licit = Request("txtlic")%>
<%
    if Request("checkobras") = "on" then
         ObrasSEng = 1
    else
         ObrasSEng = 0
    end if     
 %>


<% Select Case UCase(Request("Tipo")) %>
	<% Case "I" %>
		<% SQL = "EXECUTE insOrcamentoHana " & CodUN & "," & CodTipoOrcamento & ",'" & CodNivelDificuldade & "','" & Descricao & "'," & CodUsuario & ",'" & DataI0 & "',"& Admin & ","& Licit & ",'" & UnidAdm &"'," & ObrasSEng%>
		<% CONN.Execute(SQL) %>

		<% SQL = "EXECUTE lisMaxCodOrcamento" %>
		<% Set RS = CONN.Execute(SQL) %>
		<% CodOrcamento = RS("CodOrcamento") %>
		<% RS.Close %>
		
		<%
		If modo="" then
		'foivoce("I")
		else
		'foivoce("I"&modo)
		end if
		%>
		
		
		<% Resposta = "I" %>
		
		
		
		
		
		
		
		
	<% Case "A" %>
		<% SQL = "EXECUTE altOrcamento " & CodOrcamento & "," & CodTipoOrcamento & ",'" & CodNivelDificuldade & "','" & Descricao & "','"& datai0 & "'," & Admin & ","& Licit & ",'" & UnidAdm &"'," & ObrasSEng%>
		<% CONN.Execute(SQL) %>
		
		<%'foivoce("A")%>
		
		<% Resposta = "A" %>
        
        <%
           'Verifica se já existe um associação com outra planilha 
           if ID_Grupo > 0 then
              'Verifica se foi selecionada uma planilha, se não, elimina o grupo
              if codOrcAux > 0 then
                 teste = 1
              else
                 teste = 2
                 SQL = "delete Orcamento_Grupo where ID_Grupo=" & ID_Grupo
                 CONN.Execute(SQL)
              end if
           else
              teste = 3
              
              set rsmID=Server.CreateObject("ADODB.Recordset") 
              set rsmID=CONN.Execute("select max(ID_Grupo) as maxID from Orcamento_Grupo")
              'rsmID.Open "select max(ID_Grupo) as maxID from Orcamento_Grupo", CONN, adOpenStatic, adLockReadOnly
              'SQL = "select max(ID_Grupo) as maxID from Orcamento_Grupo"
              'rsmID.Open SQL, CONN
                   
              'if rsmID.RecordCount > 0 then
              if IsNull(rsmID("maxID")) then
                maxID = 1 
                'teste = 4
              else
                maxID = rsmID("maxID")+1
                'teste = 5
              end if 
              
                 teste=maxID
                 
              rsmID.Close
              Set rsmID = Nothing
                
              if codOrcAux > 0 then
                SQL = "insert into Orcamento_Grupo ( ID_Grupo, CodOrcamento, Tipo, CodCriador, DtCriacao ) values ( "& maxID &", "& CodOrcamento &", 'GB', "& CodUsuario &", getdate() )"
                CONN.Execute(SQL)  
                
                SQL = "insert into Orcamento_Grupo ( ID_Grupo, CodOrcamento, Tipo, CodCriador, DtCriacao ) values ( "& maxID &", "& codOrcAux &", 'AX', "& CodUsuario &", getdate() )"
                'SQL = "insert into Orcamento_Grupo ( ID_Grupo, CodOrcamento, Tipo, CodCriador, DtCriacao )"
                'SQL = " values ( 3, "& codOrcAux &", 'AX', "& CodUsuario &", getdate() )"
                CONN.Execute(SQL)
             end if
           end if 
        %>






  <% Case "R" %>
      <% SQL = "update Orcamento set oculto=0 where codorcamento=" & CodOrcamento %>
		  <% CONN.Execute(SQL) %>
		  
		  
		  
		  
		  
	<% Case "O" %>
      <% SQL = "update Orcamento set oculto=1 where codorcamento=" & CodOrcamento %>
		  <% CONN.Execute(SQL) %>







	<% Case "E" %>
	
		<% On Error Resume Next %>
	
		<% CONN.BeginTrans %>

		<% 'Executa a exclusão de todas as frentes e subs do orçamento %>
		<% SQL = "EXECUTE excOrcamentoFrente " & CodOrcamento %>
		<% CONN.Execute(SQL) %>
		<% 'Se for > 0 houve problema %>
		<% If CONN.Errors.Count = 0 Then %>
			<% 'Executa a exclusão de todos os serviços do orçamento %>
			<% SQL = "EXECUTE excOrcamentoServico " & CodOrcamento %>
			<% CONN.Execute(SQL) %>
			<% If CONN.Errors.Count = 0 Then %>
				<% 'Executa a exclusão de todos os serviços especiais do orçamento %>
				<% SQL = "EXECUTE excOrcamentoServicoEspecial " & CodOrcamento %>
				<% CONN.Execute(SQL) %>
				<% If CONN.Errors.Count = 0 Then %>
					<% 'Executa a exclusão do orçamento %>
					<% SQL = "EXECUTE excOrcamento " & CodOrcamento %>
					<% CONN.Execute(SQL) %>
					<% If CONN.Errors.Count = 0 Then %>
						<% CONN.CommitTrans %>
						
						<%'FoiVoce("E")%>
						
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
		<% Else %>
			<% CONN.RollbackTrans %>
			<% Resposta = "P" %>
		<% End If %>

<% End Select %>

<% CONN.Close %>

<%
'Julio - 18/07/06------
if (modo = "importar") or (modo = "importarproj") then
	Session("CodOrcamImport") = CodOrcamento
	Session("IndAtualiz") = IndAtualiz
	'-----Response.Redirect "uploadTester.asp?modo="&modo
    Response.Redirect("import_proj.asp?CodOrcamento="&Session("CodOrcamImport"))
  
  'Response.Redirect "upload_form.asp?modo="&modo
  
'-----------------------
else
	 If UCase(Request("Tipo")) <> "E" Then 
		 Response.Redirect "plan_planilha1.asp?Controle=" & Resposta & "&CodOrcamento=" & CodOrcamento & "&teste=" & teste
	 Else
		 'Response.Redirect "plan_planilha1.asp?Controle=" & Resposta
		 Response.Redirect "orc_principal.asp?Controle=" & Resposta
	End If
end if%>