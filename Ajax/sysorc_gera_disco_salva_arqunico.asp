<!--#include virtual="spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="spohana/include/DBConnect.inc" -->
<!--#include virtual="spohana/include/Crypt.inc" -->
<!--#include virtual="spohana/include/ConverteValor.inc"-->


<% Conn.CommandTimeout = 950000000%>

<%
Response.CharSet = "ISO-8859-1"
Response.CodePage = 28591

Session.LCID = 1046

IdLic = request("codlicitacao")
RFP = request("rfp")

set RsNome = Conn.Execute("select numero,RC_SiiS as RC, codorcamento from SysOrcLicitacao where id="& IDLic)
 'nomearq = UCase(Replace(Replace(Replace(RsNome("numero"),".",""),"/","_"),"-","")) & "_RC" & RsNome("RC")
 'nomearq = nomearq & "_RC" & RsNome("RC")
 nomearq = RsNome("codorcamento")
 
 RsNome.CLose()


'DPath = server.MapPath(".") & "\download\teste\"
DPath = "e:\sistemas\spoHana\download\ArqsSPO\"
DFile1 = "Lic_"&nomearq&".SPO"
DFile = DPath & DFile1
arq1(dfile)


'DPath = server.MapPath(".") & "\download\"
'---------------------------DFile2 = Ucase("SiiS_Pla"&nomearq&".ORC")
'---------------------------DFile = DPath & DFile2
'---------------------------arq2(dfile)


'-------------------------------------------------------------------------------

sub arq1(DiskFile)
     Set ScriptObject = Server.CreateObject("Scripting.FileSystemObject")
     Set DestFileNum = ScriptObject.CreateTextFile(DiskFile,true,false)
     
     Sql = "select * from SysOrcLicitacao where id="& IDLic
     set rs = Conn.Execute(sql)
     CodOrcamento = rs("codorcamento")
     
     Sql2 = "select codadmin from orcamento where codlicitacao="& IDLic
     set rs2 = Conn.Execute(sql2)
    
     '03/10/17 - Inclui a versão (480 para versão 4.80) e a frase
     ''''''txdmp = right("00000000000" & trim(Cstr(500)),11)
     txdmp = right("00000000000" & trim(Cstr(580)),11)
     txdmp = txdmp & left("PROGRAMA DESATUALIZADO!" & space(50),50)
     txdmp = txdmp & right("00000000000" & trim(Cstr(rs("id"))),11)
     'HANA - txdmp = txdmp & left(trim(Cstr(rs("numero")))& space(50),50)
     txdmp = txdmp & left(trim(Cstr(rs("ReqME")))& space(50),50)
     txdmp = txdmp & left(trim(Cstr(rs("titulo")))& space(250),250)
     txdmp = txdmp & right("0000000000" & trim(Cstr(rs2("Codadmin"))),10)
     txdmp = txdmp & left(trim(Cstr(rs("mesanolicitacao")))& space(7),7)
     txdmp = txdmp & left(trim(Cstr(rs("mesanoproposta")))& space(7),7)
     'txdmp = txdmp & "X"
     
     if ((rs("ObrasSEng") = True) or (RFP = "S")) then
        txdmp = txdmp & "1"
     else
        txdmp = txdmp & "0"
     end if
     
     DestFileNum.writeline encripta(txdmp)
     
     '------------------------SiiS = txdmp
     
    
    
    
     
     '-----------------------------------------------------------------------------------
     CodFrente = ""
         SQL = "EXECUTE pesPrecosOrcamentoHana " & CodOrcamento
         Set RSResumo = CONN.Execute(SQL)
         
        '#############
        txid_frente = ""
        txid_licitacao = IDLic
        txid_item = ""
        txdescricao_item = " "
        txmedida = " "
        txquantidade = ""
        txvalor = "0"
        txtipo = "1"
        txcodantigo = ""
        melimf = ""
        melimff = ""
        '#############
        
        Do While Not RSResumo.EOF
                 If Len(RSResumo("CodFrente")) = 7 Then
                    CodOK = "0" & RSResumo("CodFrente")
                 Else
                    CodOK = RSResumo("CodFrente")
                 End If
                 
                 
                 IF CodFrente <> CodOK THEN
                            txtipo = "0"
                            
                            if melimf <> left(CodOk,2) then
                          
                                    txid_item = RsResumo("itemfrente")
                                    txid_frente = RsResumo("itemfrente")
                                    txdescricao_item = RsResumo("frente")
                                    txcodantigo = RsResumo("codservicoantigo")
                                    txAUX = ""
                                    
                                      txdmp = right("00000000000" & trim(Cstr(rs("id"))),11)
                                      txdmp = txdmp & right("000000000000" & trim(Cstr(txid_item)),12)
                                      txdmp = txdmp & left(trim(Cstr(txdescricao_item))& space(40),40)
                                      txdmp = txdmp & left(trim(Cstr(txmedida))& space(15),15)
                                      txdmp = txdmp & right("0000000000000000" & trim(Cstr(txquantidade)),16)
                                      txdmp = txdmp & right("0000000000000000" & trim(Cstr("0")),16)
                                      txdmp = txdmp & left(trim(Cstr(txtipo))& space(1),1)
                                      txdmp = txdmp & right("00000000" & trim(Cstr(txid_frente)),8)
                                      txdmp = txdmp & right("000000" & trim(Cstr(txcodantigo)),6)
                                      
                                      txAUX = encripta(txdmp)
                                    
                                    DestFileNum.writeline txAUX
                                    
                                    melimf = left(CodOk,2)
                          
                          end if
                    
                          if melimff <> left(CodOk,4) then
                          
                                  txid_item = RsResumo("itemsubfrente")
                                  txid_frente = RsResumo("itemsubfrente")
                                  txdescricao_item = RsResumo("subfrente")
                                  txcodantigo = RsResumo("codservicoantigo")
                                  txAUX = ""
                                  
                                    txdmp = right("00000000000" & trim(Cstr(rs("id"))),11)
                                    txdmp = txdmp & right("000000000000" & trim(Cstr(txid_item)),12)
                                    txdmp = txdmp & left(trim(Cstr(txdescricao_item))& space(40),40)
                                    txdmp = txdmp & left(trim(Cstr(txmedida))& space(15),15)
                                    txdmp = txdmp & right("0000000000000000" & trim(Cstr(txquantidade)),16)
                                    txdmp = txdmp & right("0000000000000000" & trim(Cstr("0")),16)
                                    txdmp = txdmp & left(trim(Cstr(txtipo))& space(1),1)
                                    txdmp = txdmp & right("00000000" & trim(Cstr(txid_frente)),8)
                                    txdmp = txdmp & right("000000" & trim(Cstr(txcodantigo)),6)
                                    
                                    txAUX = encripta(txdmp)
                                  
                                  DestFileNum.writeline txAUX
                                  
                                  melimff = left(CodOk,4)
                          
                          end if
                
                
                '--------------------------------------------------
                
                
                
                          '1 Linha item
                            txid_item = CodOK
                            txid_frente = CodOk
                          '1 Linha especificacao
                            if RSResumo("NomeFrente")<>"" then
                                 if not isnull(RSResumo("NomeFrente")) then
                                   txdescricao_item = RSResumo("NomeFrente")
                                 end if
                            end if
                          '##########
                          
                          txAUX = ""
                      
                            txdmp = right("00000000000" & trim(Cstr(rs("id"))),11)
                            txdmp = txdmp & right("000000000000" & trim(Cstr(txid_item)),12)
                            txdmp = txdmp & left(trim(Cstr(txdescricao_item))& space(40),40)
                            txdmp = txdmp & left(trim(Cstr(txmedida))& space(15),15)
                            txdmp = txdmp & right("0000000000000000" & trim(Cstr(txquantidade)),16)
                            txdmp = txdmp & right("0000000000000000" & trim(Cstr("0")),16)
                            txdmp = txdmp & left(trim(Cstr(txtipo))& space(1),1)
                            txdmp = txdmp & right("00000000" & trim(Cstr(txid_frente)),8)
                            txdmp = txdmp & right("000000" & trim(Cstr(txcodantigo)),6)
                            
                            txAUX = encripta(txdmp)
                          
                            DestFileNum.writeline txAUX
                            
                            txid_licitacao = IDLic
                            txid_item = ""
                            txdescricao_item = ""
                            txmedida = ""
                            txquantidade = ""
                            txvalor = "0"
                            txtipo = "1"

                    
                          If Not isNull(RSResumo("codservicoantigo")) Then
                                  Total = CDbl(RSResumo("Coeficiente")) * CDbl(RSResumo("Preco"))
                           
                                   if RSResumo("counter")<10 then
                                	     txtid_frente1 = left(CodOk,7) & RSResumo("counter")
                                   else
                                	     txtid_frente1 = left(CodOk,6) & RSResumo("counter")
                                   end if
                                   
                                   
                                   txid_frente = txtid_frente1
                                   txid_item = right("000000000000" & trim(Cstr(RSResumo("codservicoantigo"))),12)
                                   txcodantigo = RsResumo("codservicoantigo")   
                                                             
                                  '2 Linha especificacao
                                   if RSResumo("Nome")<>"" then
                           
                                         if not isnull(RSResumo("Nome")) then
                                            txdescricao_item = RSResumo("Nome")
                                         end if
                                   
                                   end if
                                   
                                   'Julio - 25/08/2015
                                   medida = RSResumo("unimed")
                           
                           
                                  '2 Linha medida                           
                                      txmedida = medida
                                  '2 Linha qtd
                                      txquantidade = ConverteValor(RSResumo("Coeficiente"),4)
                                  '2 Linha unitario
                                      txvalor = ConverteValor(RSResumo("Preco"),2)
                                  
                                    txAUX = ""
                                    
                                    txdmp = right("00000000000" & trim(Cstr(rs("id"))),11)
                                    txdmp = txdmp & right("000000000000" & trim(Cstr(txid_item)),12)
                                    txdmp = txdmp & left(trim(Cstr(txdescricao_item))& space(40),40)
                                    txdmp = txdmp & left(trim(Cstr(txmedida))& space(15),15)
                                    txdmp = txdmp & right("0000000000000000" & trim(Cstr(txquantidade)),16)
                                    
                                    '16/06/2016 - Colocar o valor quando for "VERBA"
                                    if medida = "VB" then
                                        txdmp = txdmp & right("0000000000000000" & trim(Cstr(txvalor)),16)  
                                    else
                                        txdmp = txdmp & right("0000000000000000" & trim(Cstr("0")),16)
                                    end if
                                    
                                    txdmp = txdmp & left(trim(Cstr(txtipo))& space(1),1)
                                    txdmp = txdmp & right("00000000" & trim(Cstr(txid_frente)),8)
                                    txdmp = txdmp & right("000000" & trim(Cstr(txcodantigo)),6)
                                    
                                    txAUX = encripta(txdmp)
                                  
                                    DestFileNum.writeline txAUX
                                    
                                    txquantidade = ""
                                    txmedida = ""
                        
                        
                          End If
                  
                          CodFrente = CodOK
                 
                 
                  
                 Else
                 
                 
                 
                          Total = CDbl(RSResumo("Coeficiente")) * CDbl(RSResumo("Preco"))
                        
                        '2 Linha item
                         '--- andre melim ---
                                   
                         if RSResumo("counter")<10 then
                              txtid_frente1 = left(CodOk,7) & RSResumo("counter")
                         else
                              txtid_frente1 = left(CodOk,6) & RSResumo("counter")
                         end if                        
                                   
                         
                         'txid_frente = CodOk --- linha original
                         '--- andre melim --- fim ---
                         txid_frente = txtid_frente1
                         txid_item = right("000000000000" & trim(Cstr(RSResumo("codservicoantigo"))),12)
                         txcodantigo = RsResumo("codservicoantigo")  
                         
                        '2 Linha Descricao
                         txdescricao_item = RSResumo("Nome")
                         
                         'Julio - 25/08/2015
                         medida = RSResumo("unimed")
                         
                         
                        '2 Linha medida
                         txmedida = medida
                         
                        '2 Linha qtd
                         txquantidade = ConverteValor(RSResumo("Coeficiente"),4)
                         
                        '2 Linha unitario
                         txvalor = ConverteValor(RSResumo("Preco"),2)
                        
                        if txdescricao_item="" or isnull(txdescricao_item) then
                            txdescricao_item = txdescricao_item & " "
                        end if
                
                
                
                
                        ''''''txdmp = right("00000000000" & trim(Cstr(txid_licitacao)),11)
                        
                        txAUX = ""
                        
                        txdmp = right("00000000000" & trim(Cstr(rs("id"))),11)
                        txdmp = txdmp & right("000000000000" & trim(Cstr(txid_item)),12)
                        txdmp = txdmp & left(trim(Cstr(txdescricao_item))& space(40),40)
                        txdmp = txdmp & left(trim(Cstr(txmedida))& space(15),15)
                        txdmp = txdmp & right("0000000000000000" & trim(Cstr(txquantidade)),16)
                        
                        
                        '16/06/2016 - Colocar o valor quando for "VERBA"
                        if medida = "VB" then
                            txdmp = txdmp & right("0000000000000000" & trim(Cstr(txvalor)),16)  
                        else
                            txdmp = txdmp & right("0000000000000000" & trim(Cstr("0")),16)
                        end if
                        
                        
                        txdmp = txdmp & left(trim(Cstr(txtipo))& space(1),1)
                        txdmp = txdmp & right("00000000" & trim(Cstr(txid_frente)),8)
                        txdmp = txdmp & right("000000" & trim(Cstr(txcodantigo)),6)
                        
                        txAUX = encripta(txdmp)
                        
                        DestFileNum.writeline txAUX
                        
                        '#############
                        txid_frente = ""
                        txid_item = ""
                        txdescricao_item = " "
                        txmedida = " "
                        txquantidade = ""
                        txvalor = "0"
                        txtipo = "1"
                        '#############                    
                                        
                 END IF
                 
                 
        RSResumo.MoveNext
        Loop
     '-----------------------------------------------------------------------------------
    
     DestFileNum.Close
     set ScriptObject = nothing
    
     rs.close
     set rs = nothing
     
     RSResumo.Close
end sub

'-------------------------------------------------------------------------------

Conn.close
set Conn = nothing
%>

<html>
<body>
<input type="text" name="File1" id="File1" value="<%=DFile1%>">
<input type="text" name="File2" id="File2" value="<%'=DFile2%>">
</body>
</html>
