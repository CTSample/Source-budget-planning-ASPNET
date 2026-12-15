<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: 
  '	Data......: 05/05/1999
  '	Atualizado: 16/08/2012
  '	Por.......: Julio Cesar
  '	Descrição.: Inclusão, alteração e exclusão de serviços especiais.
  ' Atualizações: 16/08/2012 - Julio - Modificada para atualizar através de AJAX, campo a campo
  '------------------------------------------------------------------------------------------------%>

<% 'CodServicoEspecialOrig	= Request ("CodServicoEspecialOrig") %>

<% CodOrcamento			= Request("CodOrcamento") 
' PrecoUnitario		= Request("PrecoUnitario") 
' Observacao			= UCase(Request("Observacao")) 
 PrecoUnitario		= 0 
 Observacao			= "&nbsp;" 
 CodFrente			= Request("CodFrente") 

 CodServicoEspecial	= Request("CodServicoEspecial")
 CodServicoEspecialExc = Request("CodServicoEspecialExc")
 Nome					= UCase(Request("dpreco"))
 UnidadeMedida		= Request("upreco")
 
 valor					= Request("valor")
%>



<% Select Case UCase(Request("Tipo")) 
	 Case "I" 
		 'Verifica se o codigo do servico informado pertente a algum servico "normal" 
		 SQL = "EXECUTE pesServico2 '" & CodServicoEspecial & "'" 
		 Set RSServicoNormal = CONN.Execute(SQL) 
     
		 If RSServicoNormal.EOF Then 
			 SQL = "EXECUTE pesExisteServicoEspecial '" & CodServicoEspecial & "'," & CodOrcamento 
			 Set RS = CONN.Execute(SQL) 
			 If RS.EOF Then 
				 SQL = "EXECUTE insServicoEspecial '" & CodServicoEspecial & "'," & CodOrcamento & "," & UnidadeMedida & ",'" & Nome & "'," & PrecoUnitario & ",'" & Observacao & "'," & session("codusuario") 
        
				 CONN.Execute(SQL) 
				'FoiVoce("ASE")
				 Resposta = "I"
			 Else 
				 'O serviço informado já foi cadastrado para esse orçamento 
				 Resposta = "X" 
			 End If 
			 RS.Close 
		 Else 
			 Resposta = "N" 
		 End If 
		 RSServicoNormal.Close
     
     CONN.Close
     Response.Redirect "orc_servicoespecial_alt.asp?Controle=" & Resposta & "&CodOrcamento=" & CodOrcamento & "&CodFrente=" & CodFrente  & "&CodServicoEspecial=" & CodServicoEspecial
     
   Case "E"

		SQL = "EXECUTE pesUtilizouServicoEspecialHana " & CodServicoEspecialExc & "," & CodOrcamento      
		Set RS = CONN.Execute(SQL)
		If RS.EOF Then
			RS.Close
			SQL = "EXECUTE excServicoEspecialHana " & CodServicoEspecialExc & "," & CodOrcamento
             response.write(SQL)
			CONN.Execute(SQL)
			
			'FoiVoce("ASE")
			                                   
			Resposta = "E"
      
		Else
    
			RS.Close
			'O serviço informado já foi utilizado, não pode ser excluído
			Resposta = "U"
      
		End If
    
    CONN.Close
    Response.Redirect "orc_servicoespecial_alt.asp?Controle=" & Resposta & "&CodOrcamento=" & CodOrcamento & "&CodFrente=" & CodFrente & "&CodServicoEspecial=" & CodServicoEspecial
      
   Case "USE" 
      Select Case Request("qual")
          Case "npreco"       
           
              if trim(CodServicoEspecial) <> trim(valor) then
                
                  SQL = "update servicoespecial set codservicoespecial='" & valor & "' where codorcamento=" & codorcamento & " and codservicoespecial=" & CodServicoEspecial
    			        CONN.Execute(SQL)                     
                  
                  SQL = "update FrenteServico set codservico='" & valor & "' where codorcamento=" & codorcamento & " and codservico=" & CodServicoEspecial
    			        CONN.Execute(SQL)
                  
              end if
          
          Case "dpreco"
              SQL = "update servicoespecial set nome='" & UCase(valor) & "' where codorcamento=" & codorcamento & " and codservicoespecial=" & CodServicoEspecial
			        CONN.Execute(SQL)
              
          Case "upreco"
              SQL = "update servicoespecial set codunidademedida=" & valor & " where codorcamento=" & codorcamento & " and codservicoespecial=" & CodServicoEspecial
			        CONN.Execute(SQL)
              
          Case "valor"
              valor	= Replace(valor,".","")
              valor	= Replace(valor,",",".")
              'SQL = "update servicoespecial set precounitario=" & valor & ", dtValor = GETDATE(), userValor = "& session("codusuario") &" where codorcamento=" & codorcamento & " and codservicoespecial=" & CodServicoEspecial
              SQL = "update precoServicoEspecial set precounitario=" & valor & " where codorcamento=" & codorcamento & " and codservico=" & CodServicoEspecial
			        CONN.Execute(SQL)  
              
          Case "obser"
              SQL = "update servicoespecial set observacao='" & valor & "' where codorcamento=" & codorcamento & " and codservicoespecial=" & CodServicoEspecial
			        CONN.Execute(SQL)
              
      End Select
  End Select


 'CONN.Close %>