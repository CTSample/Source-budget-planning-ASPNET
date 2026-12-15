<!--#include virtual="spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="spohana/include/DBConnect.inc"-->

<%
 
 CodOrcamento	= Request("CodOrcamento") 
 CodServico	= Request("CodServico") 
 
 sql = "select codservico from PrecoServicoEspecial where CodOrcamento="& CodOrcamento &" and codservico="& CodServico 
 set rs = Conn.Execute(sql)
  
 if rs.EOF then  
    CONN.Execute("INSERT INTO PrecoServicoEspecial (CodOrcamento,CodServico,precounitario) VALUES ("& CodOrcamento &","& CodServico &",0)")
 end if 
 
 Response.Redirect "../orc_servicoespecial_alt.asp?CodOrcamento=" & CodOrcamento
 
 rs.close
 set rs = nothing 
 Conn.close
 set Conn = nothing
  
%>
   