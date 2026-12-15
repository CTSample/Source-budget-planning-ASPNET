<%@ Language=VBScript %>
<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/log_plan.inc"-->
<%'criado por Andre de Mendonça Melim - 29/08/2002%>

<%

criador=session("codusuario")
CodUN = Session("codUN")
descricao=Replace(ucase(request("novadescricao")),"'","''")
'codorcamento=request("seleplan")
codorcamento=request("codorcamento")


if request("zero")="on" then
zero=0
else
zero=1
end if



conn.Execute("copiaorcamentoHana '" & descricao & "'," & criador & "," & codorcamento & "," & CodUN)

set rs=conn.Execute("select max(codorcamento) as codorcamento from orcamento where codcriador="& criador)

codorcamentonew=rs("codorcamento")

conn.Execute("copiarorcamentofrente " & codorcamento & "," & codorcamentonew)
conn.Execute("copiafrenteservico " & codorcamento & "," &codorcamentonew&"," &zero)
conn.Execute("copiarservicoespecialHana " & codorcamento & "," &codorcamentonew)

'FoiVoce("ICopiar")

Response.Redirect("plan_planilha1.asp?codorcamento="&codorcamentonew)


%>

	

	


