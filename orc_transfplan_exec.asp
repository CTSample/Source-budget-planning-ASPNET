<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/Log_plan.inc"-->

<!--Julio - 03/10/06----------------------------------
	BLOQUEIO ACESSO NÃO AUTORIZADO-->
<%
if Request("codorcamento") = "" then
	CodOrcamentoTemp = 0
else
	CodOrcamentoTemp = Request("codorcamento")
end if

%>

<%
set RsBloqueio=conn.Execute("SELECT codun, codadmin FROM orcamento WHERE (CodOrcamento = "& CodOrcamentoTemp &") and ((codun = "& Session("CodUN") &") or (codadmin = "& Session("CodUN") &"))")
	
%>

<%if (RsBloqueio.eof and RsBloqueio.bof) and (CodOrcamentoTemp <> 0) then%>
	<br>
	<p><font face="Arial, Helvetica, sans-serif" size="5" color="#FF0000">
		<b>VOCÊ NÃO ESTÁ AUTORIZADO A ABRIR ESTA PLANILHA!!!</b>
	</font></p>
<%else%>

<!---------------------------------------------------->

<% 
SQL = "select codusuario,codun from usuario where matricula = '" & String(7-Len(Request("usuario")),"0") & Request("usuario") & "'"
Set RS = Conn.Execute(SQL)

if request("transcopy") = "trans" then
	Conn.Execute("UPDATE orcamento SET codcriador = "& RS("codusuario") &", codun = "& RS("codun") &", codadmin="& RS("codun") &" WHERE codorcamento = " & Request("codorcamento"))
	
'FoiVoce("T")
	
	CONN.Close
	Response.Redirect "orc_principal.asp"
	
elseif request("transcopy") = "copy" then

	Conn.Execute("copiarplanilha " & Request("codorcamento") & "," & RS("codusuario") & "," & RS("codun"))
	

'-------------------------- foi voce -----------
set rsfvtc=server.CreateObject("adodb.recordset")
set rsfvtc=conn.execute("select max(codorcamento) as codorcamento from orcamento where codcriador="&Rs("Codusuario"))
codorcamentotc=rsfvtc("codorcamento")
'FoiVoce("TC")
'-------------------------- fim ----------------	

	
	CONN.Close
	Response.Redirect "orc_principal.asp"
		
end if %>

<!--FIM DO BLOQUEIO PARA ACESSO NÃO AUTORIZADO------------->
<%end if%>
<!--------------------------------------------------------->
