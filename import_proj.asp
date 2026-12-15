<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/Crypt.inc" -->

<html>
<head>
<title>SPO - Sistema de Preços e Orçamentos</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

<script language="JavaScript">

function readFile(file) {
      // Check if the file is an image.
      const reader = new FileReader();
      
      document.getElementById("retornoARQ").value = "";
      
      reader.addEventListener('load', (event) => {
            document.getElementById("retornoARQ").value = event.target.result;
            document.getElementById("convARQ").submit();
      });
      
      reader.readAsBinaryString(file);
}



</script>

<%
Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000

CodOrcamento = Request("CodOrcamento") 

CodDecrip = 35


function Decripto(y)
	x = Asc(y)
	x = x-CodDecrip
	if x < 0 then
		mult = Int(x / 256)*-1
		Decripto = x+(mult*256)
	else
		Decripto = x
	end if
end function



function Decriptografar(x)

  if Len(x) > 0 then
    	For i = 1 To Len(x)
           y = y & chr(Decripto(Mid(x, i, 1)))
      Next
    
  '04/10/10  "Adaptação técnica" feita no projetista. Y maiúsculo vira "|" e dá pau pq é separador de campo.  
      Decriptografar = Replace(y,"@@@@","Y")  
  else
      Decriptografar = ""
  end if
  
end function



function carregaPlan()
      Set RS_SE =Server.CreateObject("ADODB.RecordSet")
      Set RS_SE_UM =Server.CreateObject("ADODB.RecordSet")
      Set RS_MaiorFrente =Server.CreateObject("ADODB.RecordSet")
      
      i0 = ""
      TitAtual = ""
      Titulo = ""
      contador = 1

      'cont1 = replace(encripta(request.form("retornoARQ")),"wp","")
      cont1 = request.form("retornoARQ")
      cont2 = Split(cont1,"|")
      campo = 0
      Objeto = true
      
      response.write("<br><br><br><br><br>")
      
      
      
      RS_MaiorFrente.Open "select LEFT(max(FORMAT(CodFrente, '00000000')),2) as MF from OrcamentoFrente where CodOrcamento=" & CodOrcamento, CONN
              
      'if RS_MaiorFrente.eof and RS_MaiorFrente.bof then
      if ISNULL(RS_MaiorFrente("MF")) then
         MaiorFrente = 0
      else
         MaiorFrente = CLng(RS_MaiorFrente("MF") & "000000")
      end if
      
      
      
      for each linha in cont2
      
          SQL = ""
          Tipo = ""
          Item = 0
          Descr = ""
          Versao = ""
          '----------CodServicoNovo = ""
          UM = 0
          PUnit = 0
          Quant = 0
          CodServico = ""

          cont3 = Split(linha,";")
          
          titBanco = false
          
          'response.write(Decriptografar(linha) & "<br>")
          
          for each celula in cont3
          
              campo = campo + 1
              
              if Objeto then
                  if campo = 2 then
                      '----------CONN.Execute("UPDATE Orcamento SET Descricao='"& Replace(Decriptografar(celula),"'","''") &"' WHERE CodOrcamento = "&CodOrcamento)   
                  end if
              else
                  'Coloca vírgula entre os campos
                  
                  'Pega a versão do módulo projetista      VH para Versão Hana
                  if campo = 9 then
                     Versao = Decriptografar(celula)   
                  end if
                  
                  'Pega o Item
                  if campo = 1 then
                     Item = Decriptografar(celula)
                     Item = Item + MaiorFrente 
                  end if
                  
                  'Pega a descrição
                  if campo = 2 then
                     Descr = Decriptografar(celula) 
                  end if
                   
                  'Verifica se é título, serviço de banco ou especial
                  if campo = 3 then
                      '----------CodServicoNovo = Decriptografar(celula) 
                      
                      if celula = "" then
                          Tipo = "TIT"
                      else
                          'if LEN(Decriptografar(celula)) = 8 then
                          if Left(Decriptografar(celula), 1) = "1" then
                              Tipo = "SB"
                          else
                              Tipo = "SE"
                          end if
                      end if
                  end if
                  
                  
                  'Se for campo unidade e serv especial, pega a unidade de medida
                  if campo = 4 and Tipo = "SE" then
                      '---------------------------------------------------------------------------------
                		  'Verifica se existe a unidade de medida
                			Select Case UCase(Decriptografar(celula))
                				Case "EQXDI"
                					UnidMed = "EQXDIA"
                				Case "CJXDI"
                					UnidMed = "CJXDIA"
                				Case "UNID"
                					UnidMed = "UN"
                				Case Else
                					UnidMed = UCase(Decriptografar(celula))
                			End Select
                		
                			SQLUnid = "select CodUnidadeMedida from UnidadeMedida where Nome = '"& UnidMed &"'"
                			'RS_SE_UM.Open SQLUnid, CONN
                			Set RS_SE_UM = CONN.Execute(SQLUnid) 
                			
                			if RS_SE_UM.eof and RS_SE_UM.bof then
                				UM = 0
                			else
                				UM = RS_SE_UM("CodUnidadeMedida")
                			end if
                			
                			'---------------------------------------------------------------------------------
                  end if
                  
                  
                  'Se for campo preço e serv especial, Pega o preço unitário
                  if campo = 5 and Tipo = "SE" then
                     PUnit = Decriptografar(celula) 
                  end if
                  
                  
                  'Pega a quantidade
                  if campo = 6 then
                     Quant = Decriptografar(celula) 
                  end if
                  
                  
                  'Pega código do serviço
                  if campo = 10 then
                  
                     CodServico = Decriptografar(celula) 
                     
                     'Verifica se o título é de banco
                      if Tipo = "TIT" and celula <> "" then
                          titBanco = true
                      end if
                      
                  end if
                  
              end if
              
              if campo = 10 then campo = 0 end if
              
          next
          
          response.write("<br>")                                           
                      
          if ((Objeto = false) and (Item > 0) and (Trim(Versao) = "VH")) then
            
              if Tipo = "TIT" then
                  if titBanco then
          					'----------CONN.Execute("INSERT INTO OrcamentoFrente (CodFrente,CodOrcamento,NomeFrente,Codservico) VALUES ('"& Item &"',"& CodOrcamento &",'"& Replace(Descr,"'","''") &"','"& CodServico &"')")
          				else
          					'----------CONN.Execute("INSERT INTO OrcamentoFrente (CodFrente,CodOrcamento,NomeFrente) VALUES ('"& Item &"',"& CodOrcamento &",'"& Replace(Descr,"'","''") &"')")
          				end if
                        
                        '----------response.write( "INSERT INTO OrcamentoFrente (CodFrente,CodOrcamento,NomeFrente) VALUES ('"& Item &"',"& CodOrcamento &",'"& Replace(Descr,"'","''") &"')" & "<br>" )
                        
                        CONN.Execute( "INSERT INTO OrcamentoFrente (CodFrente,CodOrcamento,NomeFrente) VALUES ('"& Item &"',"& CodOrcamento &",'"& Replace(Descr,"'","''") &"')" )
                        
              else
                  '----------CONN.Execute("INSERT INTO FrenteServico (CodFrente,CodOrcamento,CodServico,CodUN,Coeficiente,counter,indice) VALUES ("& Left(Item,6) &"00,"& CodOrcamento &",'"& CodServico &"',"& Session("codUN") &","& Replace(Quant,",",".") & "," & Right(Item,2) &",1)")
                                                                                                                                                                   
                  '----------response.write( "INSERT INTO FrenteServico (CodFrente,CodOrcamento,CodServico, codserviconovo, CodUN,Coeficiente,counter,indice) VALUES (Left(FORMAT("& Item &", '00000000'),6)+'00',"& CodOrcamento &",0,"& CodServico &","& Session("codUN") &","& Replace(Quant,",",".") & "," & Right(Item,2) &",1)" & "<br>" )
                  
                        CONN.Execute( "INSERT INTO FrenteServico (CodFrente,CodOrcamento,CodServico, codserviconovo, CodUN,Coeficiente,counter,indice) VALUES (Left(FORMAT("& Item &", '00000000'),6)+'00',"& CodOrcamento &",0,"& CodServico &","& Session("codUN") &","& Replace(Quant,",",".") & "," & Right(Item,2) &",1)" )
                  
                  if Tipo = "SE" then
                        
                     'Se o serviço não constar do banco TEV nem do banco de serviços especiais, é adicionado no banco de serviços especiais
                     'SQL = "(select codservico from servico where codservicoSiiS = '"&  Decriptografar(RS("NPRECO")) &"') UNION (select CodServicoEspecial from servicoespecial where (CodServicoEspecial = '"&  Decriptografar(RS("NANT")) &"') and (CodOrcamento = "& CodOrcamento &"))"
                     'SQL = "(select CodServicoEspecial from servicoespecial where (CodServicoEspecial = '"&  CodServico &"') and (CodOrcamento = "& CodOrcamento &"))"
                     SQL = "(select CodServico from precoservicoespecial where (CodServico = "&  CodServico &") and (CodOrcamento = "& CodOrcamento &"))"
				     RS_SE.Open SQL, CONN
                     
                     if RS_SE.eof and RS_SE.bof then
                        '----------CONN.Execute("INSERT INTO ServicoEspecial (CodServicoEspecial,CodOrcamento,CodUnidadeMedida,Nome,PrecoUnitario) VALUES ('"& CodServico &"',"& CodOrcamento &","& UM &",'"& Replace(Descr,"'","''") &"',"& Replace(PUnit,",",".") &")")
                        '----------response.write( "INSERT INTO ServicoEspecial (CodOrcamento,CodServico,PrecoUnitario) VALUES ("& CodOrcamento &","& CodServico &","& Replace(PUnit,",",".") &")" & "<br>" )
                        CONN.Execute( "INSERT INTO precoservicoespecial (CodOrcamento,CodServico,PrecoUnitario) VALUES ("& CodOrcamento &","& CodServico &","& Replace(PUnit,",",".") &")" )
                     end if
                     
                     RS_SE.close 
                        
                  end if
              end if
          end if
          
          Objeto = false
          
      next
      
      '------response.redirect( "plan_planilha1.asp?CodOrcamento="&CodOrcamento )
      
end function
                

%>

</head>
<body <% If request.form("retornoARQ") <> "" Then carregaPlan() end if%> >

    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 80%;align:center;height: 90%;margin: auto;border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Pesquisa de Serviços
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
        <br><br>
        
        <div align="center">
        		
            <label class="btn btn-success btn-sm" for="retorno">
                <input id="retorno" type="file" NAME="retorno" accept=".txt" style="display:none"
                    onchange="readFile(document.getElementById('retorno').files[0]);">                     
                Planilha (Selecione o arquivo *.txt criado no módulo projetista)
            </label>

        		<form method="post" id="convARQ">
          			<input type="hidden" id="retornoARQ" name="retornoARQ">
          			<input type="hidden" id="CodOrcamento" name="CodOrcamento" value="<%=CodOrcamento%>">
            </form>
    		</div>

        
        </div>
        
    </div>
    
    
</body>
</html>

<%	Conn.close	%>