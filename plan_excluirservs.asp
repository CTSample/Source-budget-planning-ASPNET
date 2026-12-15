<%'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio Cesar
  '	Data......: 10/10/2012
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Exclusão de frentes / grupos / subgrupos / serviços selecionados
  '------------------------------------------------------------------------------------------------%>

<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%

 CodOrcamento	= Request("CodOrcamento") 
 CodUN		= Session("codUN")
 
 'Array Frente
 Dim ArrayFrentes1()
 Dim ArrayFrentes2()
 NumItensF=0
 
 'Array Grupo
 Dim ArrayGrupos1()
 Dim ArrayGrupos2()
 NumItensG=0
 
 'Array SubGrupo
 Dim ArraySG1()
 Dim ArraySG2()
 NumItensSG=0
 
'-------------------------------------------------------------------------------

sub Excluir(oque,codservico,CodOrcamento,CodFrente,CodUN,Counter)
    Dim contar
    
    Select Case oque
        
        Case "Frente"
        
              if CodFrente <> "" then
        
                                '-----LimiteCodFrente = CDbl(CodFrente) + 1000000000
                                LimiteCodFrente = CDbl(CodFrente) + 1000000
                          
                                On Error Resume Next 
                  
                            		 CONN.BeginTrans 
                            
                            		 'Executa a exclusão da frente informada e das sub relacionadas 
                            		 SQL = "EXECUTE excOrcamentosFrentes " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente 
                            		 CONN.Execute(SQL) 
                                 response.write(SQL+"<br>")
                                 
                            		 'Se for > 0 houve problema 
                            		 If CONN.Errors.Count = 0 Then 
                            			 'Executa a exclusão dos serviços de uma determinada frente 
                            			 SQL = "EXECUTE excServicosFrentes " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente 
                            			 CONN.Execute(SQL) 
                            			 If CONN.Errors.Count = 0 Then 
                            				 'Atualiza os codigos seguintes ao que foi excluído 
                            				 '----Diferenca = 1000000000 
                            				 Diferenca = 1000000
                            				 SQL = "EXECUTE altOrcamentoFrentes " & CodOrcamento & "," & CodFrente & "," & Diferenca 
                            				 CONN.Execute(SQL) 
                            				 If CONN.Errors.Count = 0 Then 
                            					 CONN.CommitTrans 
                                       PodeExcluir = true
                            					'FoiVoce("A")
                            				 Else 
                            					 CONN.RollbackTrans 
                            				 End If 
                            			 Else 
                            				 CONN.RollbackTrans 
                            			 End If 
                            		 Else 
                            			 CONN.RollbackTrans 
                            		 End If
              End If                   
        
        
        Case "Grupo"
               
               CodSubFrente = CLng(Left(CodFrente,4)+"0000")
               CodLimiteSubFrente = CDbl(Left(CodFrente,4)&"0000") + 10000
               CodFrente = CDbl(Left(CodFrente,2)&"000000")
               LimiteCodFrente = CDbl(CodFrente) + 1000000
               
               '----CodSubFrente = CDbl(Left(CodFrente,6)+"000000")
               '----CodLimiteSubFrente = CDbl(Left(CodFrente,6)&"000000") + 1000000
               '----CodFrente = CDbl(Left(CodFrente,4)&"00000000")
               '----LimiteCodFrente = CDbl(CodFrente) + 1000000000
        
               On Error Resume Next 
		
          		 CONN.BeginTrans 
          		
          		 'Executa a exclusão da frente informada e das sub relacionadas 
          		 SQL = "EXECUTE excOrcamentosFrentes " & CodOrcamento & "," & CodSubFrente & "," & CodLimiteSubFrente
               
               'response.write("EXECUTE excOrcamentosFrentes " & CodOrcamento & "," & CodSubFrente & "," & CodLimiteSubFrente & "<br>")
                
          		 CONN.Execute(SQL) 
          		 'Se for > 0 houve problema 
          		 If CONN.Errors.Count = 0 Then 
          			 'Executa a exclusão dos serviços de uma determinada frente 
          			 SQL = "EXECUTE excServicosFrentes " & CodOrcamento & "," & CodSubFrente & "," & CodLimiteSubFrente
                 
                 'response.write("EXECUTE excServicosFrentes " & CodOrcamento & "," & CodSubFrente & "," & CodLimiteSubFrente & "<br>")
                  
          			 CONN.Execute(SQL) 
          			 If CONN.Errors.Count = 0 Then 
          				 'Atualiza os codigos seguintes ao que foi excluído 
          				 '----Diferenca = 1000000 
          				 Diferenca = 10000
          				 SQL = "EXECUTE altOrcamentoGrupo " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente & "," & CodSubFrente & "," & Diferenca
                   
                   'response.write("EXECUTE altOrcamentoGrupo " & CodOrcamento & "," & CodFrente & "," & LimiteCodFrente & "," & CodSubFrente & "," & Diferenca)
                    
          				 CONN.Execute(SQL) 
          				 If CONN.Errors.Count = 0 Then 
          					 CONN.CommitTrans 
          				'FoiVoce("A")
          					 'Resposta = "E" 
          				 Else 
          					 CONN.RollbackTrans 
          					 'Resposta = "P1" 
          				 End If 
          			 Else 
          				 CONN.RollbackTrans 
          				 'Resposta = "P2" 
          			 End If 
          		 Else 
          			 CONN.RollbackTrans 
          			 'Resposta = "P3" 
          		 End If 
        
        Case "Subgrupo"
       
               'LimiteCodFrente = CDbl(Left(CodFrente,4)&"0000") + 10000
               'CodLimiteSubFrente = CLng(Left(CodFrente,4)+"0000") 
               
               
               
               CodSSubFrente = CDbl(CodFrente)
               '----CodSubFrente = CDbl(Left(CodFrente,6)+"000000")
               '----LimiteCodSubFrente = CDbl(Left(CodFrente,6)&"000000") + 1000000
               CodSubFrente = CDbl(Left(CodFrente,4)+"0000")
               LimiteCodSubFrente = CDbl(Left(CodFrente,4)&"0000") + 10000
              
              'response.write(LimiteCodFrente+" - "+CodLimiteSubFrente+" - "+CodSSubFrente)
              
               On Error Resume Next 
		
          		 CONN.BeginTrans 
          
          		 'Executa a exclusão dos serviços da frente 
               
          		 SQL = "EXECUTE excServicosFrente " & CodOrcamento & "," & CodSSubFrente 
          		 CONN.Execute(SQL) 
          		 'Se for > 0 houve problema 
          		 If CONN.Errors.Count = 0 Then 
          			 'Executa a exclusão de uma determinada frente
                 
                 'response.write("EXECUTE excSSubFrente " & CodOrcamento & "," & CodSSubFrente)
                  
          			 SQL = "EXECUTE excSSubFrente " & CodOrcamento & "," & CodSSubFrente 
          			 CONN.Execute(SQL) 
          			 If CONN.Errors.Count = 0 Then 
          				 'Atualiza os codigos seguintes ao que foi excluído 
          				 '----Diferenca = 1000 
          				 Diferenca = 100
          				 SQL = "EXECUTE altOrcamentoSubGrupo " & CodOrcamento & "," & CodSubFrente & "," & LimiteCodSubFrente & "," & CodSSubFrente & "," & Diferenca
                    
          				 CONN.Execute(SQL) 
          				 If CONN.Errors.Count = 0 Then 
          					 CONN.CommitTrans
          					
          			'	FoiVoce("A")
          					
          					 'Resposta = "E" 
          				 Else 
          					 CONN.RollbackTrans 
                     'response.write("teste")
          					 'Resposta = "P" 
          				 End If 
          			 Else 
          				 CONN.RollbackTrans 
          				 'Resposta = "P" 
          			 End If 
          		 Else 
          			 CONN.RollbackTrans 
          			 'Resposta = "P" 
          		 End If 
        
        Case "Servico"
       
             'alterar contador qdo excluir servico
              
              'set rscount=conn.Execute("select counter from frenteservico where codorcamento="& CodOrcamento &" and codfrente="& CodFrente &" and codservico='"& codservico&"'")
              'contar=rscount("counter")
              'contar=Counter
              
              SQL = "EXECUTE excFrenteServicoHana " & CodFrente & "," & CodOrcamento & "," & Counter
              CONN.Execute(SQL) 
                
              'do while not rscount.eof
              conn.Execute("update frenteservico set counter=counter-1 where codorcamento="& CodOrcamento &" and codfrente="& CodFrente &" and counter>"&Counter)
              
              'response.write("update frenteservico set counter=counter-1 where codorcamento="& CodOrcamento &" and codfrente="& CodFrente &" and counter>"&contar)
              
              'rscount.movenext
              'loop
              'rscount.close
              
              		 'Exclui servico de uma frente 
              		 'SQL = "EXECUTE excFrenteServico " & CodFrente & "," & CodOrcamento & ",'" & CodServico & "'," & CodUN
                     'SQL = "EXECUTE excFrenteServicoHana " & CodFrente & "," & CodOrcamento & "," & Counter
                   
                   'response.write("EXECUTE excFrenteServico " & CodFrente & "," & CodOrcamento & ",'" & CodServico & "'," & CodUN)
                    
              		 'CONN.Execute(SQL) 
                   
              	   'FoiVoce("A")
              		
              		'Resposta = "E" 
        
    End Select
    
end sub


'-------------------------------------------------------------------------------     


sub ReordernarFrentes()
  
Dim i, Maior
Maior=0
ReDim ArrayFrentes2(NumItensF)

For i = 1 to NumItensF 

    For Each item In ArrayFrentes1
        if item > Maior then
            if i = 1 then
                Maior = item
            else
                if item < ArrayFrentes2(i-1) then
                    Maior = item
                end if
            end if
        end if
    Next
    
    ArrayFrentes2(i) = Maior
    Maior = 0
Next

For Each item In ArrayFrentes2
    'Response.Write(item & "<br />")
    'response.write("Frente --> "+item+"<br>")
    call Excluir("Frente","",CodOrcamento,item,CodUN,0)
Next

end sub


'-------------------------------------------------------------------------------


sub ReordernarGrupos()
  
Dim i, Maior
Maior=0
ReDim ArrayGrupos2(NumItensG)

For i = 1 to NumItensG 

    For Each item In ArrayGrupos1
        if item > Maior then
            if i = 1 then
                Maior = item
            else
                if item < ArrayGrupos2(i-1) then
                    Maior = item
                end if
            end if
        end if
    Next
    
    ArrayGrupos2(i) = Maior
    Maior = 0
Next

For Each item In ArrayGrupos2
    'Response.Write(item & "<br />")
    call Excluir("Grupo","",CodOrcamento,item,CodUN,0)
Next

end sub


'-------------------------------------------------------------------------------


sub ReordernarSG()
  
Dim i, Maior
Maior=0
ReDim ArraySG2(NumItensSG)

For i = 1 to NumItensSG 

    For Each item In ArraySG1
        if item > Maior then
            if i = 1 then
                Maior = item
            else
                if item < ArraySG2(i-1) then
                    Maior = item
                end if
            end if
        end if
    Next
    
    ArraySG2(i) = Maior
    Maior = 0
Next

For Each item In ArraySG2
    'Response.Write(item & "<br />")
    call Excluir("Subgrupo","",CodOrcamento,item,CodUN,0)
Next

end sub


'-------------------------------------------------------------------------------


'----For Each X IN Request.Form

'----    if left(X,2) = "cb" then
       
        '----item = left(X,14)
        '----item = left(X,10)
        
        
        
        
For i = Request.Form.Count To 1 Step -1
    campo = Request.Form.Key(i) 
    
    if left(campo,2) = "cb" then 
    
        item = left(campo,10)
             
        '----if right(item,9) = "000000000" then
        if right(item,6) = "000000" then
              '----CodFrente = left(right(item,12),3) & "000000000"
              CodFrente = left(right(item,8),2) & "000000"
              ReDim Preserve ArrayFrentes1(NumItensF)
              ArrayFrentes1(NumItensF) = CodFrente
              NumItensF = NumItensF + 1
        '----elseif right(item,6) = "000000" then
        elseif right(item,4) = "0000" then
              '----CodFrente = left(right(item,12),6) & "000000"
              CodFrente = left(right(item,8),4) & "0000"
              ReDim Preserve ArrayGrupos1(NumItensG)
              ArrayGrupos1(NumItensG) = CodFrente
              NumItensG = NumItensG + 1
        '----elseif right(item,3) = "000" then
        elseif right(item,2) = "00" then
              '----CodFrente = left(right(item,12),9) & "000"
              CodFrente = left(right(item,8),6) & "00"
              ReDim Preserve ArraySG1(NumItensSG)
              ArraySG1(NumItensSG) = CodFrente
              NumItensSG = NumItensSG + 1
        else
              '----CodFrente = left(right(item,12),9) & "000"
              CodFrente = left(right(item,8),6) & "00"
              Counter = right(item,2)
              '----------CodFrente = CINT(left(right(item,8),2)) & Mid(right(item,8),3,4) & "00"
              
              'Se veio da planilha 9. Se veio da depuração é 6.
              if request("praOnde") = "Planilha" then
                 serv = Trim(right(X,9))
              else
                 serv = Trim(right(X,6))
              end if 
               response.write(item&"<br>")
              call Excluir("Servico",serv,CodOrcamento,CodFrente,CodUN, Counter)
        end if
        
    end if
    
Next







if NumItensSG > 0 then
  ReordernarSG()
end if

if NumItensG > 0 then
  ReordernarGrupos()
end if

if NumItensF > 0 then
  ReordernarFrentes()
end if

                   
CONN.Close 

if request("praOnde") = "Planilha" then
    Response.Redirect "plan_planilha3.asp?CodOrcamento=" & CodOrcamento & Session("FiltroPlan")
else
    Response.Redirect "orc_cons.asp?CodOrcamento=" & CodOrcamento
end if

%>