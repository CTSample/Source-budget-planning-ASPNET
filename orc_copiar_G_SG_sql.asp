<%@ Language=VBScript %>
<!--#include file="include/DBConnect.inc"-->

<!--Julio - 03/10/06----------------------------------
 BLOQUEIO ACESSO NÃO AUTORIZADO-->
<%
if CodOrcamento = "" then
 CodOrcamentoTemp = 0
else
 CodOrcamentoTemp = CodOrcamento
end if

%>

<!--#include file="include/bloqueio.asp"-->

<!---------------------------------------------------->

<%
'Julio - 08/03/2018
'Verifica se a operação pode ser executada---------------------------------------------------------------------------------     

codorcamento = request("codorcamento")
coditem = request("coditem")
frente = CInt(Mid(coditem,1,2))
grupo = CInt(Mid(coditem,1,4))
subgrupo = CLng(Mid(coditem,1,6))
tipo = request("tipo")

'response.write(tipo&" - "&codorcamento&" - "&coditem&" - "&frente&" - "&grupo)

set verifica=conn.Execute("select CodOrcamento from Orcamento where CodOrcamento=" & request("codorcamento") & " and CodLicitacao is null")
if verifica.EOF then
      Response.write "Esta operação não é permitida!!<br>"
      response.end
end if


set verifica=conn.Execute("select CodOrcamento from Orcamento where CodOrcamento=" & request("codorcamento") & " and (CodUN="& session("CodUn") &" or CodAdmin="& session("CodUn") &")")
if verifica.EOF then
      Response.write "Esta operação não é permitida!!<br>"
      response.end
end if

if session("codgrupousuario") < 2 then
        Response.write "Acesso Negado.<br>"
        response.end
end if

'-----------------------------------------------------------------------------------------------------------------------------'  
%>


<%
'set codmax=conn.Execute("select max(codfrente) codmax from orcamentofrente where codorcamento="&request("codorcamento"))

if tipo = "G" then

    if LEN(frente)=1 then
      NDigit = 7
    end if
    
    if LEN(frente)=2 then
      NDigit = 8
    end if
    
    SQL = "select LEFT((max(codfrente)+10000),"& NDigit-4 &") codprox"
    SQL = sql & " from orcamentofrente"
    SQL = sql & " where codorcamento="& codorcamento &" and CodFrente like '"& frente &"%' and LEN(CodFrente)=" & NDigit
    SQL = sql & " and not CodFrente like '%000000' and CodFrente like '%0000'"
    
    Set RSPG = CONN.Execute(SQL)
    
    if not RSPG.EOF then
    
        SQL2 = "insert into orcamentofrente(codfrente,codorcamento,nomefrente,codservico,grpmercad,dtgm,usergm)"
        SQL2 = SQL2 & " select '"& RSPG("codprox") &"'+right(codfrente,4) codfrente,codorcamento,nomefrente,codservico,grpmercad,dtgm,usergm"
        SQL2 = SQL2 & " from orcamentofrente"
        SQL2 = SQL2 & " where codorcamento="& codorcamento
        SQL2 = SQL2 & " and codfrente like '"& grupo &"%'"
        SQL2 = SQL2 & " and len(codfrente)=" & NDigit
        
        SQL3 = "insert into frenteservico(codfrente,codorcamento,codservico,codun,coeficiente,counter,dtultalt,userultalt)"
        SQL3 = SQL3 & " select '"& RSPG("codprox") &"'+right(codfrente,4) codfrente,codorcamento,codservico,codun,coeficiente,counter,dtultalt,userultalt"
        SQL3 = SQL3 & " from frenteservico"
        SQL3 = SQL3 & " where codorcamento="& codorcamento 
        SQL3 = SQL3 & " and codfrente like '"& grupo &"%'" 
        SQL3 = SQL3 & " and len(codfrente)=" & NDigit
        
        CONN.Execute(SQL2)
        CONN.Execute(SQL3)
    
    end if
    
end if

if tipo = "SG" then

    if LEN(grupo)=3 then
      NDigit = 7
    end if
    
    if LEN(grupo)=4 then
      NDigit = 8
    end if
    
    SQL = "select LEFT((max(codfrente)+100),"& NDigit-2 &") codprox "
    SQL = sql & " from orcamentofrente "
    SQL = sql & " where codorcamento="& codorcamento &" and CodFrente like '"& grupo &"%' and LEN(CodFrente)=" & NDigit
    SQL = sql & " and not CodFrente like '%0000' and CodFrente like '%00'"
    
    Set RSPSG = CONN.Execute(SQL)
    
    if not RSPSG.EOF then
    
        SQL2 = "insert into orcamentofrente(codfrente,codorcamento,nomefrente,codservico,grpmercad,dtgm,usergm)"
        SQL2 = SQL2 & " select '"& RSPSG("codprox") &"'+right(codfrente,2) codfrente,codorcamento,nomefrente,codservico,grpmercad,dtgm,usergm"
        SQL2 = SQL2 & " from orcamentofrente"
        SQL2 = SQL2 & " where codorcamento="& codorcamento
        SQL2 = SQL2 & " and codfrente like '"& subgrupo &"%'"
        SQL2 = SQL2 & " and len(codfrente)=" & NDigit
        
        SQL3 = "insert into frenteservico(codfrente,codorcamento,codservico,codun,coeficiente,counter,dtultalt,userultalt)"
        SQL3 = SQL3 & " select '"& RSPSG("codprox") &"'+right(codfrente,2) codfrente,codorcamento,codservico,codun,coeficiente,counter,dtultalt,userultalt"
        SQL3 = SQL3 & " from frenteservico"
        SQL3 = SQL3 & " where codorcamento="& codorcamento 
        SQL3 = SQL3 & " and codfrente like '"& subgrupo &"%'" 
        SQL3 = SQL3 & " and len(codfrente)=" & NDigit
        
        CONN.Execute(SQL2)
        CONN.Execute(SQL3)
    
    end if
    
end if

'response.write(SQL2 & "<br>")

'response.write(SQL3)

%>
  
<%
'if len(codmax("codmax"))=7 then
'codmax=left(codmax("codmax"),1)+1
'else
'codmax=left(codmax("codmax"),2)+1
'end if
%>
    
<%'----conn.Execute("dobrafrente "&request("codorcamento")&","&request("codfrente")&","&codmax)%>

<!--Carrega o combo do filtro da planilha------------------------------------>
    <%if Instr(1, Session("FiltroPlan"), "combofiltro=true") <> 0 then%>
			<% Session("Filtro") = "" %>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
			<% SQL = "select Cast((CASE WHEN LEN(fs.codfrente) < 8 THEN '0' ELSE '' END + Cast(Left(fs.codfrente,(CASE WHEN LEN(fs.codfrente) < 8 THEN '5' ELSE '6' END)) as varchar(6)) + CASE WHEN fs.counter < 10 THEN '0' ELSE '' END + Cast(fs.counter as varchar(2))) as varchar(8)) as codfrente from frenteservico fs where (right(codfrente,2) <> '00') and (fs.codorcamento = " & request("codorcamento") & ") UNION select Cast((CASE WHEN LEN(codfrente) < 8 THEN '0' ELSE '' END + Cast(codfrente as varchar(8))) as varchar(8)) as codfrente from orcamentofrente where codorcamento = " & request("codorcamento") & " order by codfrente" %>
			<% Set RSFiltro = CONN.Execute(SQL) %>
			<%do while not RSFiltro.eof%>
          <% Session("Filtro") = Session("Filtro") & RSFiltro("codfrente") & "#" %>					
			<%RSFiltro.movenext%>
			<%loop%>
			<%RSFiltro.close%>
		<%end if%>
<!--------------------------------------------------------------------------->

<%
	Response.Redirect("plan_planilha3.asp?codorcamento="&request("codorcamento")&Session("FiltroPlan"))
%>
