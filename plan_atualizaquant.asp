<%@ Language=VBScript %>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<html>
<head>
<title>Atualiza quant</title>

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
            
        Sub atualizaQuant(item,quant)
        
            item2 = Left(Right("00000000" & item, 8), 6)
            counter = Right(item, 2)
            
            sql = "update FrenteServico set Coeficiente=" & quant
            sql = sql & " where CodOrcamento="& CodOrcamento &" and CodFrente='"& item2 &"00' and Counter='"& counter &"'"      
            CONN.Execute(sql) 
            'response.write(sql&"<br>")
            
        End Sub          
                  
        cnnStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=e:\Sistemas\spo\upload\QuantPlanilhas\"& request("arq") &";Extended Properties='Excel 12.0 Macro;HDR=YES';"

        Set cnnExel = server.CreateObject("ADODB.CONNECTION")
        
        cnnExel.open cnnStr
        
        set quant = cnnExel.Execute("select item, quantidade from [Itens$]")
                  
                  
                  
        do while not quant.eof
            
            if quant("item") <> "" then
                call atualizaQuant(quant("item"),replace(quant("quantidade"),",","."))
            end if
            
        quant.movenext
        loop
        
        
      Response.redirect(Session("VoltarPlan"))
        
        %>



</head>
</html>