<!--#include virtual="spohana/include/DBConnect.inc"-->


<%
     Resposta = "X"

     Function IncluirGrupo(codorcamento,codfrente,codservico,LimiteCodFrente,NomeSubFrente)
      
          		 'Esta pesquisa indentifica as possíveis subfrentes dentro de uma frente. 
          		 SQL = "EXECUTE pesProxCodSubFrente " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente 
          		 Set RS = CONN.Execute(SQL) 
          
          		 'Se esta condição for verdadeira, ainda não existem sub-frentes para a frente. 
          		 If len(RS("ProxCodSubFrente")) = 1 Then 
              			 'Este bloco de código é o responsável pela inclusão da primeira sub-frente 
              			 If len(CodFrente) = 7 Then 
              				   ProxCodSubFrente = Left(CodFrente,2) & "10000" 
              			 Else 
              				   ProxCodSubFrente = Left(CodFrente,3) & "10000" 
              			 End If 
          		 Else 
          			     'Este bloco de código é o responsável pela inclusão das demais sub-frentes. 
              			 'É feita uma verificação para identificar se já existem as 99 sub-frentes 
              			 'que são permitidas. 
              			 If len(RS("ProxCodSubFrente")) = 7 Then 
              				 If Mid(RS("ProxCodSubFrente"),2,2) < 99 Then 
              					 If Mid(RS("ProxCodSubFrente"),2,2) < 9 Then 
              						 ProxCodSubFrente = Left(RS("ProxCodSubFrente"),2) & (CInt(Mid(RS("ProxCodSubFrente"),3,1)) + 1) & "0000" 
              					 Else 
              						 ProxCodSubFrente = Left(RS("ProxCodSubFrente"),1) & (CInt(Mid(RS("ProxCodSubFrente"),2,2)) + 1) & "0000" 
              					 End If 
              				 Else 
              					 Resposta = "M" 
              				 End If 
              			 Else 
              				 If Mid(RS("ProxCodSubFrente"),3,2) < 99 Then 
              					 If Mid(RS("ProxCodSubFrente"),3,2) < 9 Then 
              						 ProxCodSubFrente = Left(RS("ProxCodSubFrente"),3) & (CInt(Mid(RS("ProxCodSubFrente"),4,1)) + 1) & "0000" 
              					 Else 
              						 ProxCodSubFrente = Left(RS("ProxCodSubFrente"),2) & (CInt(Mid(RS("ProxCodSubFrente"),3,2)) + 1) & "0000" 
              					 End If 
              				 Else 
              					 Resposta = "M" 
              				 End If 
              			 End If 
          		 End If 
          		
          		 SQL2 = "EXECUTE pesExisteGrupo_SubGrupo " & CodOrcamento & ",'" & Left(CodFrente,2) & "'" & ",'"& codservico &"', 2" 
          		 Set RS2 = CONN.Execute(SQL2) 
          		 If RS2.EOF Then 
          			 'Se a resposta for diferente de M, está tudo ok e será realizada a inclusão. 
          			 'Caso contrário, uma mensagem de alerta será exibida. 
          			 If Resposta <> "M" Then 
          				 SQL = "EXECUTE insOrcamentoFrente "&ProxCodSubFrente&","&CodOrcamento&",'"&Replace(NomeSubFrente,"'","''")+"','"+codservico+"'" 	
          				 CONN.Execute(SQL) 
          				 
          				 IncluirGrupo = ProxCodSubFrente
          				 
          			'FoiVoce("A")
          				 Resposta = "I" 
          			 End If 
          		Else   
                 IncluirGrupo = RS2("codfrente")                     
          			 Resposta = "X" 
          		End If
          		
     End Function     
	
%>




<%

   Function IncluirSUBGrupo(codorcamento,codfrente,codservico,CodSubFrente,LimiteCodSubFrente,NomeSSubFrente) 
   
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
        		 End If 
        		
        		
        		
        		 SQL2 = "EXECUTE pesExisteGrupo_SubGrupo " & CodOrcamento & ",'" & Left(CodSubFrente,4) & "'" & ",'"& codservico &"', 4" 
        		 Set RS2 = CONN.Execute(SQL2) 
        		 If RS2.EOF Then 
              			 'Se a resposta for diferente de M, está tudo ok e será realizada a inclusão. 
              			 'Caso contrário, uma mensagem de alerta será exibida. 
              			 If Resposta <> "M" Then 
                    				 SQL = "EXECUTE insOrcamentoFrente "&ProxCodSSubFrente&","&CodOrcamento+",'"&Replace(NomeSSubFrente,"'","''")+"','"+codservico+"'" 
                    				 CONN.Execute(SQL) 
                                      				
                    				 IncluirSUBGrupo = ProxCodSSubFrente
                    				
                    				  'Atualiza o Grupo de Mercadorias de acordo com a Frente**********************************
                    				  'SQL = "UPDATE OrcamentoFrente SET GrpMercad="& len(CodSubFrente) &" where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSSubFrente
                    				  'CONN.Execute(SQL)
                    				  'if Len(ProxCodSSubFrente) = 7 then
                    				  If left(CodSubFrente,1) = 0 Then
                                     codfrente = CINT(left(CodSubFrente,2))
                                     SQL = "UPDATE OrcamentoFrente SET GrpMercad=(select GrpMercad from OrcamentoFrente where  codorcamento=" & codorcamento & " and codfrente like '"& codfrente &"%000000' and len(codfrente)=7) where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSSubFrente
                              else
                                     codfrente = CINT(left(ProxCodSSubFrente,2))
                                     SQL = "UPDATE OrcamentoFrente SET GrpMercad=(select GrpMercad from OrcamentoFrente where  codorcamento=" & codorcamento & " and codfrente like '"& codfrente &"%000000' and len(codfrente)=8) where codorcamento=" & codorcamento & " and codfrente = " & ProxCodSSubFrente
                              end if 
                              
                              
                              CONN.Execute(SQL)
                              '****************************************************************************************
                            
                    				
                    				
                    				
                    			   'FoiVoce("A")
                    				 Resposta = "I" 
              			 End If 
        		Else
              		   IncluirSUBGrupo = RS2("codfrente") 
              			 Resposta = "X" 
        		End If
		
		End Function
		
%>





<% 

'--------Function IncluirServico(CodOrcamento,CodServicoSub, CoeficienteSub, CodUN, CodFrente, LC116, NBS)
Function IncluirServico(CodOrcamento,CodServicoSub, CoeficienteSub, CodUN, CodFrente)
 
     SQL = "EXECUTE pesOrcamento " & CodOrcamento 
		 Set RS = CONN.Execute(SQL) 
		 DataI0 = RS("DataI0") 
		 RS.Close 
		
				 PrecoUnitario = "" 
		
				 'Pesquisa pelo preco do servico no cadastro de servicos "normais" 
				 'SQL = "EXECUTE pesPrecoUnitarioServico " & CodUN & "," & Session("coddiret") & ",'" & DataI0 & "','" & CodServicoSub & "'"
                 SQL = "EXECUTE pesPrecoUnitarioServicoHana '" & DataI0 & "','" & CodServicoSub & "'"
                  
				 Set RS = CONN.Execute(SQL) 
				 
				 If not RS.EOF Then 
					 PrecoUnitario = RS("PrecoUnitario") 
				 End If 
				 RS.Close 
		
				 'Caso nao tenha encontrado o preco do servico, procura para ver se e um especial 
				 If PrecoUnitario = "" Then 
                 
					 'SQL = "EXECUTE pesExisteServicoEspecial '" & CodServicoSub & "'," & CodOrcamento 
                     SQL = "EXECUTE pesExisteServicoEspecialHana '" & CodServicoSub & "'," & CodOrcamento

					 Set RS = CONN.Execute(SQL) 
                     
					 If not RS.EOF Then 
						 PrecoUnitario = RS("PrecoUnitario") 
					 End If 
					 RS.Close 
                     
				 End If 
				
				
				 'Caso nao tenha encontrado preco, executa a pesquisa pra ver se o servico existe 
				 'If PrecoUnitario = "" Then 
				'	 SQL = "EXECUTE pesServico2 '" & CodServicoSub & "'" 
					'' Set RS = CONN.Execute(SQL) 
					'' If not RS.EOF Then 
				'		 'Nao existe valor para o servico 
					'	 Resposta =  "V" 
					 'Else 
						 'O servico não existe 
				'		 Resposta = CodServicoSub 
				'	 End If 
				'	 RS.Close 
				'' End If 
					
				
				 If PrecoUnitario <> "" Then 
    					 'SQL = "EXECUTE pesExisteFrenteServico " & CodFrente & "," & CodOrcamento & ",'" & CodServicoSub & "'," & CodUN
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
          							 'SQL = "EXECUTE insFrenteServicoHana " & CodFrente & "," & CodOrcamento & "," & CodServicoSub & "," & CodUN & "," & CoeficienteSub &"," & Contar  &",'" & LC116 &"','" & NBS & "'"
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
    
    
	
End Function

%>




<%
'Número do Preço
cod = request("cod")

CodUN		= Session("codUN")

'Dados do Grupo
'--------SQL = "select CodServico, DescrSiiS from Servico where CodServico=(select pai from Servico where CodServico=(select pai from Servico where CodServico='"& cod &"'))"
'--------Set RSGrupo = CONN.Execute(SQL)

codorcamento = request("codorcamento")
codfrente = request("codfrente")
'--------codservico = RSGrupo("CodServico")
LimiteCodFrente = CodFrente+1000000
'--------NomeSubFrente = RSGrupo("DescrSiiS")

'Verifica se está inserindo na Frente ou no SubGrupo
if Right(codfrente,6) = "000000" THEN
      'Recebe o grupo que acabou de ser incluído
      CodSubFrente = IncluirGrupo(codorcamento,codfrente,codservico,LimiteCodFrente,NomeSubFrente)
      
      If len(CodSubFrente) = 7 Then
         CodSubFrente = "0" & CodSubFrente 
      End if
      
      LimiteCodSubFrente = CodSubFrente+10000
      
      'Dados do SubGrupo
      SQL = "select CodServico, DescrSiiS, LC116, NBS_SAP from Servico where CodServico=(select pai from Servico where CodServico='"& cod &"')"
      Set RSSubGrupo = CONN.Execute(SQL)
      
      codservico = RSSubGrupo("CodServico")
      NomeSSubFrente = RSSubGrupo("DescrSiiS")
      LC116 = RSSubGrupo("LC116")
      NBS = RSSubGrupo("NBS_SAP")
      
      'Recebe o SUBgrupo que acabou de ser incluído
      CodSubGrupo = IncluirSUBGrupo(codorcamento,codfrente,codservico,CodSubFrente,LimiteCodSubFrente,NomeSSubFrente)
ELSE
      CodSubGrupo = codfrente
END IF

      'Insere o serviço
      '--------x = IncluirServico(CodOrcamento,cod, 0, CodUN, CodSubGrupo, LC116, NBS)
      
      '--------x = SQL = "select CodServico, DescrSiiS from Servico where CodServico=(select pai from Servico where CodServico=(select pai from Servico where CodServico='"& cod &"'))"
      '--------x = Set RSServ = CONN.Execute(SQL)
      
      x = IncluirServico(CodOrcamento,cod, 0, CodUN, CodSubGrupo)


CONN.Close

%>