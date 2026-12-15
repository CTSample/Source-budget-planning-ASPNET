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
  '	Descrição.: Exportação de planilha para o SIIS - Licitante vencedora
  '------------------------------------------------------------------------------------------------
  
NumRC = Request("NumRC")
ID = Request("ID")

      On Error Resume Next
      
      SQL = "PlanilhaLICITANTESiiS_XML2 " & NumRC & "," & ID
      conn.Execute(SQL)
      
      
      'Exportação para o SGC
      SQL = "PlanilhaSGC_XML " & NumRC & "," & ID
      conn.Execute(SQL)
      
      
      If Err.Number <> 0 Then
      
          Response.Write ("Erro ") &Err.Number&"." &Err.Description&"."
          
      else
      
          Response.Redirect("sysorc_principal.asp")
      
      End if
      
      
      
      
      
       
%>