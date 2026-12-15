<%
'Option Explicit
Response.Charset = "utf-8"
Response.CodePage = 65001
Response.ContentType = "text/html; charset=utf-8"
%>
 
<!--#include file="include/utils.asp" -->
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

<%
conn.CommandTimeout =500000000
Server.ScriptTimeout=500000000

CodOrc = Request("CodOrc")
'CodOrc = 61076

Dim rsCab, rsPlan, sqlCab, sqlPlan, payloadJson
       
inicio = Timer        
sqlCab = "EnviaSAPContratoCabecalho " & CodOrc
Set rsCab = Server.CreateObject("ADODB.Recordset")
Set rsCab = CONN.Execute(sqlCab)
Response.Write "ConsultaCAB: " & (Timer - inicio) & " segundos<br>"

inicio = Timer
sqlPlan = "EnviaSAPContratoPlanilha " & CodOrc
Set rsPlan = Server.CreateObject("ADODB.Recordset")
Set rsPlan = CONN.Execute(sqlPlan)
Response.Write "ConsultaPLAN: " & (Timer - inicio) & " segundos<br>"

' Função simples para escapar strings em JSON
Function JsonEscape(ByVal s)
  If IsNull(s) Then s = ""
  s = CStr(s)
  s = Replace(s, "\", "\\")
  s = Replace(s, """", "\""")
  ' Normaliza quebras de linha para \n
  s = Replace(s, vbCrLf, "\n")
  s = Replace(s, vbCr, "\n")
  s = Replace(s, vbLf, "\n")
  ' Tab e outros (opcional)
  s = Replace(s, vbTab, "\t")
  JsonEscape = s
End Function





Dim firstItem : firstItem = True
Dim out

out = "{""Contrato"":{"

' Se houver registros, pegue cabeçalho da primeira linha
If Not rsCab.EOF Then
      inicio = Timer
      Dim NumeroAcompanhamento, Fornecedor_cnpj, Tipo_doc_compras, Inicio_per_validade, Fim_da_validade
      NumeroAcompanhamento = rsCab("NumeroAcompanhamento")
      Fornecedor_cnpj      = rsCab("Fornecedor_cnpj")
      Tipo_doc_compras     = rsCab("Tipo_doc.compras")
      Inicio_per_validade  = rsCab("Inicio_per.validade")
      Fim_da_validade      = rsCab("Fim_da_validade")
    
      out = out & """Cabecalho"":{"
      out = out & """NumeroAcompanhamento"":""" & JsonEscape(NumeroAcompanhamento) & ""","
      out = out & """Fornecedor_cnpj"":"""      & JsonEscape(Fornecedor_cnpj) & ""","
      out = out & """Tipo_doc_compras"":"""     & JsonEscape(Tipo_doc_compras) & ""","
      out = out & """Inicio_per_validade"":"""  & JsonEscape(Inicio_per_validade) & ""","
      out = out & """Fim_da_validade"":"""      & JsonEscape(Fim_da_validade) & """"
      out = out & "},"
      
      Response.Write "CAB: " & (Timer - inicio) & " segundos<br>"
      
      Dim arr()
      Dim i
      ReDim arr(0)
      i = 0

      inicio = Timer
    ' Se houver registros, pegue os dados da planilha
    If Not rsPlan.EOF Then
    
      'out = out & """ContratoItens"":{""Itens"":["
      
      out = out & """ContratoItens"":{""Itens"":"
      
      Do While Not rsPlan.EOF
      
        ReDim Preserve arr(i)
        
        'If Not firstItem Then out = out & ","
        'firstItem = False
    
        'out = out & "{"
        'out = out & """NumeroServico"":"""       & JsonEscape(rsPlan("NumeroServico")) & ""","
        'out = out & """Itemizacao"":"""          & JsonEscape(rsPlan("Itemizacao")) & ""","
        'out = out & """Material_nbs"":"""        & JsonEscape(rsPlan("Material_nbs")) & ""","
        'out = out & """Texto_breve"":"""         & JsonEscape(rsPlan("Texto_breve")) & ""","
        'out = out & """QuantidadePrevista"":"""  & JsonEscape(rsPlan("QuantidadePrevista")) & ""","
        'out = out & """UM_pedido"":"""           & JsonEscape(rsPlan("UM_pedido")) & ""","
        'out = out & """Preco_liq_pedido"":"""    & JsonEscape(rsPlan("Preco_liq.pedido")) & """"
        'out = out & "}"
        
        arr(i) = arr(i) & "{"
        arr(i) = arr(i) & """NumeroServico"":"""       & JsonEscape(rsPlan("NumeroServico")) & ""","
        arr(i) = arr(i) & """Itemizacao"":"""          & JsonEscape(rsPlan("Itemizacao")) & ""","
        arr(i) = arr(i) & """Material_nbs"":"""        & JsonEscape(rsPlan("Material_nbs")) & ""","
        arr(i) = arr(i) & """Texto_breve"":"""         & JsonEscape(rsPlan("Texto_breve")) & ""","
        arr(i) = arr(i) & """QuantidadePrevista"":"""  & JsonEscape(rsPlan("QuantidadePrevista")) & ""","
        arr(i) = arr(i) & """UM_pedido"":"""           & JsonEscape(rsPlan("UM_pedido")) & ""","
        arr(i) = arr(i) & """Preco_liq_pedido"":"""    & JsonEscape(rsPlan("Preco_liq.pedido")) & """"
        arr(i) = arr(i) & "}"
        
        i = i + 1
    
        rsPlan.MoveNext
      Loop
      
      out = out & "[" & Join(arr, ",") & "]"
      
      'out = out & "]}"  ' fecha ContratoItens
      
      out = out & "}"  ' fecha ContratoItens
      
      Response.Write "PLAN: " & (Timer - inicio) & " segundos<br>"
    End If
End If

out = out & "}}"    ' fecha Contrato e raiz

rsCab.Close : Set rsCab = Nothing
rsPlan.Close : Set rsPlan = Nothing
conn.Close : Set conn = Nothing
%>

<%=out%>



