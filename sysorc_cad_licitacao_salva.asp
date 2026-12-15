<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True

Server.ScriptTimeout=9500000

%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<html>

<%Conn.CommandTimeout = 9500000%>

<head>
<title>Licitações</title>

</head>

<body bgcolor="#FFFFFF" background="img/fun_men.jpg" text="#000000" link="#000099" vlink="#990000" alink="#FF0000">



<%   

on error resume next                                

Sql = "select id from SysOrcLicitacao where CodOrcamento="& request("CodOrcamento")

set rs = Conn.Execute(sql)

      if not rs.eof then%>
      
      <!--
      <font color="#000099"><b><font face="Arial, Helvetica, sans-serif" size="2">Licitação número <i><%'= request("numero") %></i> já cadastrada !</font></b></font>
      -->
      <%
            response.redirect("sysorc_principal.asp")
            response.end
      end if



Sql = "insert into SysOrcLicitacao (numero,titulo,CodUN,CodUNAutoriz,CodUnCria,mesanolicitacao,mesanoproposta,indice,codTipoOrcamento,CodOrcamento,codcriador,Dt_Cadastro) values "
Sql = Sql & "('0/00', '"& replace(replace(request("titulo"),"'","''"),"POL.",chr(34)) &"',NULL,"& request("UNAutoriz") &","& Session("codUN") &",'"& request("mesanolicitacao") &"','"& request("mesanoproposta") &"',"& replace(request("indice"),",",".") & "," & request("CodTipoOrcamento") & "," & request("CodOrcamento") & "," & Session("codUsuario") &",getDate())"

Conn.Execute(sql)
 
Sql = "select * from SysOrcLicitacao where codorcamento="& request("CodOrcamento")
response.write(sql & "<br>")
set rs = Conn.Execute(sql)
IdLic = rs("id")

Conn.execute("update orcamento set codlicitacao="& Idlic &"where codorcamento='"&request("codorcamento")&"'")

'foivoce_L("I")
%>

<!--
<font color="#000099"><b><font face="Arial, Helvetica, sans-serif" size="2">Licitação número <%'=NumLicit%> cadastrada com sucesso !</font></b></font><br>
-->

<a href="sysorc_principal.asp" ONMOUSEOVER="self.status='Voltar';return true;" ONMOUSEOUT="self.status='';return true;">voltar</a>
<p>&nbsp;</p>
<%
Conn.close
set Conn = nothing

If Err.Number <> 0 Then
   Response.write(Err.Number)
   response.write("<br>")
   response.write(Err.description)
   response.write("<br>")
   response.write(query)
   response.write("<br><br>")
   response.end
end if
                          
on error goto 0

'Response.Redirect("sysorc_exporta_SIIS_CAD_LICIT.asp?codorcamento=" & request("CodOrcamento") & "&codtipoorcamento=" & request("CodTipoOrcamento") & "&opcCriacao=" & request("opcCriacao"))
Response.Redirect("sysorc_principal.asp")

%>
</body>
</html>