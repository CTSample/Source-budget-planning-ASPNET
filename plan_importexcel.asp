<%@ Language=VBScript %>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<html>
<head>
<title>Importação Excel</title>

        <!-----------------------------------------------------
      	 BLOQUEIO ACESSO NÃO AUTORIZADO-->
        <%
        
        CodOrcamento = Request("CodOrcamento")
        
        if CodOrcamento = "" then
      	 CodOrcamentoTemp = 0
        else
      	 CodOrcamentoTemp = CodOrcamento
        end if
      
        %>
      
        <!--#include file="include/bloqueio.asp"-->
      
        <!---------------------------------------------------->
                  
        <%
        
        cnnStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=e:\Sistemas\spoHana\upload\Planilhas\"& request("arq") &";Extended Properties='Excel 12.0 Xml;HDR=YES;IMEX=0';"

        Set cnnExel = server.CreateObject("ADODB.CONNECTION")
        
        cnnExel.open cnnStr
        
        set plan = cnnExel.Execute("select TIPO,ESPECIF,NPRECO,UNID,QUANT,PUNIT from [Plan$]")
        
        cod_areas = "32,33,34,35,36,37,38,39,40,41,42,45,50,51,52,53,54"
        unid = 0
        
        '--------------------------------------------------------------------------------------------------
        Function buscaUnid(valor)
                          
            SQL = "select codunidademedida from UnidadeMedida where nome = '" & valor & "'"
        	  Set RSunid = CONN.Execute(SQL)
            
            if RSunid.eof then
                buscaUnid = 0
            else
                buscaUnid = RSunid("codunidademedida")    
            end if
            
            RSunid.Close
            
	    End Function
	    '--------------------------------------------------------------------------------------------------
		    
		'--------------------------------------------------------------------------------------------------
        Function buscaNPreco(valor)
                          
            'SQL = "select CodServico from Servico where CodServicoSiiS = '" & valor & "'"
            SQL = "select CodServico from banco.dbo.Servicos where Tipo_BE='1' and CodServico = " & CINT(Right(valor,8))
        	Set RSnpreco = CONN.Execute(SQL)
            
            if RSnpreco.eof then
                buscaNPreco = 0
            else
                buscaNPreco = RSnpreco("CodServico")    
            end if
            
            RSnpreco.Close
            
	    End Function
	    '--------------------------------------------------------------------------------------------------
        
        
        
        '--------------------------------------------------------------------------------------------------
        Function buscaNPrecoEspecial(valor)
                          
            'SQL = "select CodServico from Servico where CodServicoSiiS = '" & valor & "'"
            SQL = "select CodServico from PrecoServicoEspecial where codorcamento="& CodOrcamento &" and CodServico = " & CINT(Right(valor,8))
        	Set RSnpreco = CONN.Execute(SQL)
            
            if RSnpreco.eof then
                buscaNPrecoEspecial = 0
            else
                buscaNPrecoEspecial = 1   
            end if
            
            RSnpreco.Close
            
	    End Function
	    '--------------------------------------------------------------------------------------------------
        
        
		    
	    '--------------------------------------------------------------------------------------------------
	    Function verifica(qual, valor)
                          
            verifica = ""
            
            if qual = "código" then
                if IsNumeric(valor) = false then
                    verifica = "O Núm. de Preço deve ser numérico"
                elseif InStr(cod_areas,Mid(valor,1,2)) <= 0 then
                    verifica = "Núm. de Preço TEV *"
                elseif Len(valor) <> 6 then
                    verifica = "O Núm. de Preço deve ter 6 dígitos"
                elseif Mid(valor,5 ,2) = "00" then
                    verifica = "Núm. de Preço terminado em 00"
                elseif buscaCodigo(valor) <> "NE" then
                    'verifica = "Núm. de preço já cadastrado"
                    verifica = "JaTem"
                end if
            elseif qual = "descr" then
                if valor = "vazio" then
                    verifica = "Campo descrição vazio"
                elseif Len(Trim(valor)) > 40 then
                    verifica = "Campo descrição com mais de 40 caracteres"
                end if
            elseif qual = "unid" then
                if Len(Trim(valor)) = 0 then
                    verifica = "Campo unidade vazio"
                else
                    unid = buscaUnid(valor)
                    
                    if unid = 0 then
                       verifica = "Unid. inválida"
                    end if
                end if
            elseif qual = "valor" then
                if IsNumeric(valor) = false then
                    'verifica = "O valor deve ser numérico"
                    verifica = 0
                else
                    verifica = valor
                end if
            end if
            
        End Function
        '--------------------------------------------------------------------------------------------------
        
        '--------------------------------------------------------------------------------------------------
        Function buscaCodigo(valor)
                
            SQL = "select codservicoespecial from ServicoEspecial where CodOrcamento=" & CodOrcamento & " and codservicoespecial = '" & valor & "'"
        	  Set RSCodigo = CONN.Execute(SQL)
            
            if RSCodigo.eof then
                buscaCodigo = "NE"
            else
                buscaCodigo = RSCodigo("codservicoespecial")    
            end if
            
            RSCodigo.Close
            
		    End Function
		    '--------------------------------------------------------------------------------------------------
		    
		    
		    '--------------------------------------------------------------------------------------------------
		    Sub incluirServ(codserv,descr,un,preco)
              sql = "insert into servicoespecial (CodOrcamento,CodServicoEspecial,CodUnidadeMedida,Nome,PrecoUnitario)" 
              sql = sql & " values (" & CodOrcamento & ",'" & codserv & "'," & un & ",'" & UCase(descr) & "'," & replace(preco,",",".") & ")" 
              'response.write(sql&"<br>")     
              CONN.Execute(sql) 
            End Sub
            '--------------------------------------------------------------------------------------------------
            
            
            '--------------------------------------------------------------------------------------------------
		    Sub incluirServEsp(codserv,preco)
              sql = "insert into precoservicoespecial (CodOrcamento,CodServico,PrecoUnitario)" 
              sql = sql & " values (" & CodOrcamento & "," & codserv & "," & replace(preco,",",".") & ")" 
              CONN.Execute(sql) 
            End Sub
            '--------------------------------------------------------------------------------------------------
                                
            '--------------------------------------------------------------------------------------------------
		    Sub atualizarServEsp(codserv,preco)
              sql = "update PrecoServicoEspecial set PrecoUnitario=" & replace(preco,",",".") & " where CodOrcamento=" & CodOrcamento & " and CodServico=" & codserv
              CONN.Execute(sql) 
            End Sub
            '--------------------------------------------------------------------------------------------------
        
        
        '--------------------------------------------------------------------------------------------------
		    Sub incluirOF(codfrente,nf)
            sql = "insert into OrcamentoFrente (CodOrcamento,CodFrente,NomeFrente)" 
            sql = sql & " values (" & CodOrcamento & "," & codfrente & ",'" & UCase(nf) & "')" 
            'response.write(sql&"<br>")     
            CONN.Execute(sql) 
        End Sub
        '--------------------------------------------------------------------------------------------------
        
        
        '--------------------------------------------------------------------------------------------------
		    Sub incluirFS(codfrente,cs,coef,counter)
            'HANA sql = "insert into FrenteServico (CodOrcamento,CodFrente,CodServico,CodUN,Coeficiente,Counter)"        
            'HANA sql = sql & " values (" & CodOrcamento & "," & codfrente & ",'" & cs & "'," & session("CodUN") & ",Round(" & replace(coef,",",".") & ",2)," & counter & ")"
            
            sql = "insert into FrenteServico (CodOrcamento,CodFrente,CodServico,CodUN,Coeficiente,Counter,CodServicoNovo)"        
            sql = sql & " values (" & CodOrcamento & "," & codfrente & ",'0'," & session("CodUN") & ",Round(" & replace(coef,",",".") & ",2)," & counter & ", "& cs &")"
            
            'response.write(sql&"<br>")     
            CONN.Execute(sql) 
        End Sub
        '--------------------------------------------------------------------------------------------------
		    
		    
		    '--------------------------------------------------------------------------------------------------
		    'Pega a maior frente da primeira planilha--------------------
        SQL = "select IsNull(Max(Cast(Left(codfrente,Len(codfrente)-6) as Int)),0) as MaxFrente from orcamentofrente where codorcamento = " & CodOrcamento
        Set RSMF = CONN.Execute(SQL)
        
        if RSMF.eof then
            MaxFrente = 0
        else
            MaxFrente = RSMF("MaxFrente")
        end if
        
        RSMF.Close
        '--------------------------------------------------------------------------------------------------
                  
        
        F = MaxFrente
        G = 0
        SG = 0
        S = 0          
       
       
        TipoAtual = ""
                 
        do while not plan.eof
        
            Incluir = false
            NPRECO = ""
            unid = ""
            Jatem = 0
            
            response.write(plan("QUANT")&" - "&plan("PUNIT")&" - ""<br>")
            
            'Verifica se o tipo está preenchido e com os valores F/G/SG/S
            if plan("TIPO") <> ""  then
                Select Case plan("TIPO")
                    Case "F"    
                        '-----------response.write(plan("TIPO"))
                        
                        if plan("ESPECIF") <> ""  then
                            'Se chegar a 99 Frentes sai do loop
                            if F = 99 then
                               exit do
                            end if
                             
                            Incluir = true
                            TipoAtual = plan("TIPO")
                            
                            F = Right("0" & (F + 1),2)
                            G = 0
                            SG = 0
                            S = 0 
                        end if
                        
                        
                    Case "G" 
                        '-----------response.write(plan("TIPO"))
                        
                        if plan("ESPECIF") <> ""  then
                            if TipoAtual <> "" then
                               'Se chegar a 99 Grupos sai do loop
                               if G = 99 then
                                   exit do
                               end if 
                               
                               Incluir = true
                               TipoAtual = plan("TIPO")
                               
                               G = Right("0" & (G + 1),2)
                               SG = 0
                               S = 0 
                            end if
                        end if

                        
                    Case "SG" 
                        '-----------response.write(plan("TIPO"))
                        
                        if plan("ESPECIF") <> ""  then
                            if ((TipoAtual <> "") and (TipoAtual <> "F")) then
                               'Se chegar a 99 Subgrupos sai do loop
                                if SG = 99 then
                                   exit do
                                end if
                                 
                               Incluir = true
                               TipoAtual = plan("TIPO")
                               
                               SG = Right("0" & (SG + 1),2)
                               S = 0 
                            end if
                        end if
                        
                        
                    Case "S"
                    
                        if ((TipoAtual = "SG") or (TipoAtual = "S")) then
                            'Se chegar a 99 Serviços sai do loop
                            if S = 99 then
                               exit do
                            end if
                        
                           TipoAtual = plan("TIPO")
                           
                            'response.write(plan("TIPO") & " - ")
                            
                            'Verifica se está com npreço e se é banco ou especial
                            if plan("NPRECO") <> ""  then
                            
                                NPRECO = buscaNPreco(plan("NPRECO")) 
                                'NPRECO = 0
                                quant = replace(replace(verifica("valor", plan("QUANT")),".",""),",",".")
                                
                                'BANCO
                                if NPRECO <> 0 then
                                
                                    '-----------response.write(NPRECO & " BANCO - "& quant)
                                    Incluir = True
                                    S = Right("0" & (S + 1),2)
                                
                                else
                                     
                                    NPRECO = CINT(Right(plan("NPRECO"),8))
                                    punit = replace(replace(verifica("valor", plan("PUNIT")),".",""),",",".")
                                    quant = replace(replace(verifica("valor", plan("QUANT")),".",""),",",".")
                                     
                                     
                                    Jatem = buscaNPrecoEspecial(plan("NPRECO"))
                                    
                                    if Jatem = 1 then 
                                        call atualizarServEsp(NPRECO,punit)     
                                    else
                                        call incluirServEsp(NPRECO,punit)
                                    end if
                                    
                                    Incluir = True
                                    S = Right("0" & (S + 1),2)
                                    
                                
                                    'ESPECIAL
                                    ' --HANA--  if plan("ESPECIF") <> "" then
                                    ' --HANA--    d = plan("ESPECIF")
                                    ' --HANA--  else
                                    ' --HANA--    d = "vazio"
                                    ' --HANA--  end if
                                    
                                    ' --HANA--  NPRECO = plan("NPRECO")
                                    
                                    ' --HANA--  msg = ""
                                    ' --HANA--  if msg = "" then msg = verifica("código", plan("NPRECO")) end if
                                    ' --HANA--  if msg = "" then msg = verifica("descr", d) end if
                                    ' --HANA--  if msg = "" then msg = verifica("unid", plan("UNID")) end if
                                    'if msg = "" then msg = verifica("valor", servs("valor")) end if
    
                                    
                                    ' --HANA--  punit = replace(replace(verifica("valor", plan("PUNIT")),".",""),",",".")
                                    
                                    ' --HANA--  if msg="" then
                                        '-----------response.write(plan("NPRECO") & " SE_OK "& quant& " - "& punit)
                                        'Incluir nos Serviços Especiais
                                        ' --HANA--  call incluirServ(NPRECO,plan("ESPECIF"),unid,punit)
                                        ' --HANA--  Incluir = True
                                        ' --HANA--  S = Right("0" & (S + 1),2)
                                    ' --HANA--  else
                                        '-----------response.write("SE_ERRO " & msg)
                                        
                                        ' --HANA--  if msg = "JaTem" then
                                           ' --HANA--  Incluir = True
                                           ' --HANA--  S = Right("0" & (S + 1),2)
                                        ' --HANA--  end if
                                        
                                    ' --HANA--  end if
                                
                                end if
                                
                                
                            else
                                
                                '-----------response.write("SEM NPRECO")
                                
                            end if
                        
                        end if
                        
                    Case Else
                    
                        '-----------response.write("SEM TIPO")
                        
                End Select
                
                '-----------response.write("     =>  "& Incluir & " - " & F&G&SG&S & "<br>")
                
                'Incluir na Planilha
                if Incluir then
                    Select Case plan("TIPO")
                        Case "F"  
                            'response.write(F&"000000" &" - "& plan("ESPECIF")&" - "& NPRECO&" - "& unid&" - "& quant &" - "& punit)
                            call incluirOF(F&"000000", plan("ESPECIF"))
                        Case "G"  
                            'response.write(F&G&"0000" &" - "& plan("ESPECIF")&" - "& NPRECO&" - "& unid&" - "& quant &" - "& punit)
                            call incluirOF(F&G&"0000", plan("ESPECIF"))
                        Case "SG" 
                            'response.write(F&G&SG&"00" &" - "& plan("ESPECIF")&" - "& NPRECO&" - "& unid&" - "& quant &" - "& punit)
                            call incluirOF(F&G&SG&"00", plan("ESPECIF"))
                        Case "S"  
                            'response.write(F&G&SG&S &" - "& plan("ESPECIF")&" - "& NPRECO&" - "& unid&" - "& quant &" - "& punit)
                            call incluirFS(F&G&SG&"00",NPRECO,quant,S)
                    End Select
                response.write("<br>")
                end if
                
                
                
            end if
            
        plan.movenext
        loop
         
        
        Response.redirect(Session("VoltarPlan"))
        
        %>



</head>
</html>