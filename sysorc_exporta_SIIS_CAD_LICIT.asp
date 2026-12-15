<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
Server.ScriptTimeout=950000000
conn.CommandTimeout=950000000
%>

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 05/05/2014
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Exportação de planilha para o SIIS - Cadastro da Licitação
  '------------------------------------------------------------------------------------------------
  
CodOrcamento = Request("CodOrcamento")
CodTipoOrcamento = request("CodTipoOrcamento")
Classif = ""

Select Case CodTipoOrcamento
  
    Case 1 Classif = "I"
    
    Case 2 Classif = "D"

End Select    

%>

<html>
<title></title>
<body>

<%
      if request("opcCriacao") = "on" then
          SQL = "PlanilhaSiiS_XML_QUANTPERC " & CodOrcamento & ", '" & Classif & "'"
      else
          SQL = "PlanilhaSiiS_XML_QUANTIGUAL " & CodOrcamento & ", '" & Classif & "'"
      end if
      
      'response.write(SQL)
      conn.Execute(SQL)
      
      'PlanilhaSiiS_XML 26, 'Despesa'
      'set arquivo = conn.Execute(SQL)
      
      'set fs=Server.CreateObject("Scripting.FileSystemObject")
      'fs.CopyFile(arquivo("arquivo")),('ftp://portal.sabesp.com.br:21/Teste/TesteSAP/SPO/RCMemorizada')

      'response.write(arquivo("arquivo"))

      Response.Redirect("sysorc_principal.asp")
      
      
%>

<script>
window.opener.location.reload(false);
window.close();
</script>

</body>
<html>
