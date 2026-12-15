<!--BLOQUEIO ACESSO NÃO AUTORIZADO-->

<%

set RsBloqueio=conn.Execute("SELECT id FROM SysorcLicitacao WHERE id="& idLicita &" and (coduncria="& session("CodUn") &" or codunautoriz="& session("CodUn") &")" )
	
if ((RsBloqueio.eof and RsBloqueio.bof) and ((session("codgrupousuario") < 9) and (inStr(Session("Acessos"),"AVALIA") <= 0))) then
    
    Response.redirect("bloqueio_Licita_Negado.asp")

    Response.End

end if

%>

<!---------------------------------------------------->