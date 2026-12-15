<%@ Language=VBScript %>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<html>
<head>
<title>Serviços Especiais - Importação</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/jquery/jquery-3.6.0.min.js"></script>

<script>
function marcardesmarcar(obj){
    $(".marcar").each(
        function() {
            $(this).prop("checked", obj.checked);
        }
    );
}
</script>


</head>
<body>


    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 95%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Serviços Especiais - Importação
        </div>
        
        
                  <!--Julio - 03/10/06----------------------------------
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
        
        
        <div class="overflow-scroll" style="width: 100%;height: 90%;" align="center">
        
                  <table border="0" width="90%" align="center" cellpadding="5">
                      <tr>
                          <td>
                              <a href="orc_servicoespecial_alt.asp?CodOrcamento=<%=CodOrcamento%>" class="btn btn-primary btn-sm"><< voltar</a>&nbsp;
                              <b>*Obs.: </b>Os números de preço pertencentes à faixa de código de uso EXCLUSIVO da área de preços (TEV) não serão importados.
                          </td>
                      <tr>
                  </table>
        
                  <%
                  origem = request("origem")
                  cod_areas = "32,33,34,35,36,37,38,39,40,41,42,50,51,52,53,54"
                  unid = 0
                  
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
                              verifica = "Núm. de preço já cadastrado"
                          end if
                      elseif qual = "descr" then
                          'if Len(Trim(valor)) = 0 then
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
                              verifica = "O valor deve ser numérico"
                          end if
                      end if
                      
                  End Function
                  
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
          		    
          		    
          		    Sub incluirServ(codserv,descr,un,preco,obs)
                      sql = "insert into servicoespecial (CodOrcamento,CodServicoEspecial,CodUnidadeMedida,Nome,PrecoUnitario,Observacao)" 
                      sql = sql & " values (" & CodOrcamento & ",'" & codserv & "'," & un & ",'" & UCase(descr) & "'," & replace(preco,",",".") & ",'" & obs & "')"      
                      CONN.Execute(sql) 
                  End Sub
                  
                  
                  if origem = "excel" then
                  
                          cnnStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=e:\Sistemas\spo\upload\ServEspeciais\"& request("arq") &";Extended Properties='Excel 12.0 Macro;HDR=YES';"

                          Set cnnExel = server.CreateObject("ADODB.CONNECTION")
                          
                          cnnExel.open cnnStr
                          
                          set servs = cnnExel.Execute("select npreco, descr, unid, valor, obs from [Servs$]")
                          
                  else
                  
                          planSelecionada = request("sel1") 
                  
                          sql = "select se.codservicoespecial as npreco, se.nome as descr, un.nome as unid, se.precounitario as valor, se.observacao as obs"
                          sql = sql & " from servicoespecial se inner join unidademedida un ON se.codunidademedida=un.codunidademedida"
                          sql = sql & " where (se.codorcamento="& planSelecionada &") and (left(se.codservicoespecial,2) in (32,33,34,35,36,37,38,39,40,41,42,45,49,50,51,52,53,54,55,60,61,62,63,64,65,66,67,68,69))"
                          'sql = sql & " and (se.codservicoespecial not in (select codservicoespecial from servicoespecial where (codorcamento="& CodOrcamento &")))"
                          sql = sql & " order by se.codservicoespecial"
                            
                          set servs=conn.Execute(sql)
                          
                          if servs.eof then%>
                              <br>
                              <font face="verdana, arial" size="3"><b>Todos os serviços da planilha selecionada já constam da sua planilha!</b></font>
                        <%end if
                          
                  end if%>
                  
                  
                  <table border="1" width="90%" align="center" cellpadding="5">
                      <tr style="background-color:#396da0; color: #fff;">
                          <!---------------
                          <td width="2%" align="center" style="border: #000 1px solid;"><input class="marcar" type="checkbox" style="zoom: 1.3;" id="idmestre" onchange="javascript: marcardesmarcar(this);"></td>
                          ---------------->
                          <td width="6%" align="center" style="border: #000 1px solid;">Núm. Preço</td>
                          <td width="30%" align="center" style="border: #000 1px solid;">Descrição</td>
                          <td width="6%" align="center" style="border: #000 1px solid;">Unid. Medida</td>
                          <td width="10%" align="center" style="border: #000 1px solid;">Valor</td>
                          <td width="30%" align="center" style="border: #000 1px solid;">Observação</td>
                          <td width="18%" align="center" style="border: #000 1px solid;">Status</td>
                      </tr>
                    
                      <%do while not servs.eof%>
                      
                          <%
                          if servs("descr") <> "" then
                              d = servs("descr")
                          else
                              d = "vazio"
                          end if
                          
                          if servs("npreco") <> "" then
                          
                              msg = ""
                              if msg = "" then msg = verifica("código", servs("npreco")) end if
                              if msg = "" then msg = verifica("descr", d) end if
                              if msg = "" then msg = verifica("unid", servs("unid")) end if
                              if msg = "" then msg = verifica("valor", servs("valor")) end if
                          
                          %>
                              <tr style="font-size:12px; font:Verdana, Arial, Helvetica, sans-serif">
                                <!---------------  
                                <td align="center" style="border:#000000 1px solid"><%'if msg="" then%><input class="marcar" type="checkbox" style="zoom: 1.3;"><%'end if%></td>
                                ----------------------->
                                <td align="center" style="border:#000000 1px solid"><%=servs("npreco")%></td>
                                <td style="border:#000000 1px solid"><%=servs("descr")%></td>
                                <td align="center" style="border:#000000 1px solid"><%=servs("unid")%></td>
                                <td align="right" style="border:#000000 1px solid"><% if servs("valor") <> "" then response.write(FormatNumber(servs("valor"),2)) else response.write("&nbsp;") end if%></td>
                                <td style="border:#000000 1px solid"><%=servs("obs")%></td>
                                
                                <%if msg="" then%>
                                    <td style="border:#000000 1px solid" bgcolor="#cfc">Importado</td>
                                    <%call incluirServ(servs("npreco"),servs("descr"),unid,servs("valor"),servs("obs"))%>
                                <%else%>
                                    <td style="border:#000000 1px solid"><%=msg%></td>
                                <%end if%>
                              </tr>
                          <%end if%>
                          
                      <%servs.movenext
                      loop
                      %>
                  
                  </table>
                  
                  
                  
                  <%conn.Close%>
                  
          </div>
        
    </div>


</body>
</html>

