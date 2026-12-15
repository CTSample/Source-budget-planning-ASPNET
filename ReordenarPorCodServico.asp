<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
Server.ScriptTimeout=30000
conn.CommandTimeout=30000
%>

<!--Julio - 03/10/06----------------------------------
	BLOQUEIO ACESSO NÃO AUTORIZADO-->
<%
if Request("codorcamento") = "" then
	CodOrcamentoTemp = 0
else
	CodOrcamentoTemp = Request("codorcamento")
end if

%>

<!--#include file="include/bloqueio.asp"-->

<!---------------------------------------------------->

<%Set RsBloqueio=nothing%>

<%CONN.BeginTrans%>

<%CONN.Execute("EXECUTE ReordenarPorCodServico "& Request("codorcamento"))%>  

<% If CONN.Errors.Count = 0 Then %>

			<% CONN.CommitTrans %>
      <%Response.Redirect "plan_planilha3.asp?codorcamento=" & Request("codorcamento") & Session("FiltroPlan")%>
      
<% Else %>

      <% CONN.RollbackTrans %>
      
      <table width="100%" border="1" cellspacing="0" cellpadding="0" align="center">
				<tr bgcolor="#FDE7C6" bordercolor="#000099"> 
					<td bordercolor="#330099" align="center">
						<b>Ocorreu um erro ao efetuar o comando.</b>
					</td>
				</tr>
			</table>

			<br><br>

			<a href="plan_planilha3.asp?codorcamento=<%=Request("codorcamento")&Session("FiltroPlan")%>"><img src="img\btvoltar.gif" border="0"></a>

<% End If %>

<% CONN.EndTrans %>
		
<% CONN.Close %>

