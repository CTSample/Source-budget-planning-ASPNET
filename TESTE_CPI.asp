<%
'Option Explicit
Response.Charset = "utf-8"
Response.CodePage = 65001
Response.ContentType = "text/html; charset=utf-8"
%>
 
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->

<%
'Tela de teste para envio do CPI, para o Estevan - 23/06/26
conn.CommandTimeout =500000000
Server.ScriptTimeout=500000000

CodOrc = Request("CodOrc")

if CodOrc = "" then
	CodOrcamentoTemp = 0
else
	CodOrcamentoTemp = CodOrc
end if

%>
<!--#include file="include/bloqueio.asp"-->
<%

if inStr(Session("Acessos"),"TESTECPI") <= 0 then
        Response.write "Acesso Negado.<br>"
        response.end
end if

Dim rs, sql
        
sql = "EnviaSAPContratoTESTES " & CodOrc
            
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs = CONN.Execute(SQL)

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
If Not rs.EOF Then
  Dim NumeroAcompanhamento, Fornecedor_cnpj, Tipo_doc_compras, Inicio_per_validade, Fim_da_validade
  NumeroAcompanhamento = rs("NumeroAcompanhamento")
  Fornecedor_cnpj      = rs("Fornecedor_cnpj")
  Tipo_doc_compras     = rs("Tipo_doc.compras")
  Inicio_per_validade  = rs("Inicio_per.validade")
  Fim_da_validade      = rs("Fim_da_validade")

  out = out & """Cabecalho"":{"
  out = out & """NumeroAcompanhamento"":""" & JsonEscape(NumeroAcompanhamento) & ""","
  out = out & """Fornecedor_cnpj"":"""      & JsonEscape(Fornecedor_cnpj) & ""","
  out = out & """Tipo_doc_compras"":"""     & JsonEscape(Tipo_doc_compras) & ""","
  out = out & """Inicio_per_validade"":"""  & JsonEscape(Inicio_per_validade) & ""","
  out = out & """Fim_da_validade"":"""      & JsonEscape(Fim_da_validade) & """"
  out = out & "},"
  
  

  out = out & """ContratoItens"":{""Itens"":["
  
  Do While Not rs.EOF
    If Not firstItem Then out = out & ","
    firstItem = False

    out = out & "{"
    out = out & """NumeroServico"":"""        & JsonEscape(rs("NumeroServico")) & ""","
    out = out & """Itemizacao"":"""          & JsonEscape(rs("Itemizacao")) & ""","
    out = out & """Material_nbs"":"""        & JsonEscape(rs("Material_nbs")) & ""","
    out = out & """Texto_breve"":"""         & JsonEscape(rs("Texto_breve")) & ""","
    out = out & """QuantidadePrevista"":"""  & JsonEscape(rs("QuantidadePrevista")) & ""","
    out = out & """UM_pedido"":"""           & JsonEscape(rs("UM_pedido")) & ""","
    out = out & """Preco_liq_pedido"":"""    & JsonEscape(rs("Preco_liq.pedido")) & """"
    out = out & "}"
    

    rs.MoveNext
  Loop

  out = out & "]}"  ' fecha ContratoItens
End If

out = out & "}}"    ' fecha Contrato e raiz

rs.Close : Set rs = Nothing
conn.Close : Set conn = Nothing
%>

<%=out%>



