<%@ Language=VBScript %>
<!--#include virtual="spohana/include/DBConnect.inc"-->

<%
cod = request("cod")
codorcamento = request("codorcamento")
codfrente = CINT(left(request("codfrente"),2))
codgrupo =  CINT(left(request("codfrente"),4))


'Se for frente
if right(request("codfrente"),6) = "000000" then  
    if Len(codfrente) = 1 then
        SQL = "UPDATE OrcamentoFrente SET GrpMercad='"& cod &"', dtGM = GETDATE(), userGM = "& session("codusuario") &" where codorcamento=" & codorcamento & " and codfrente like '"& codfrente &"%00' and len(codfrente)=7"
    else
        SQL = "UPDATE OrcamentoFrente SET GrpMercad='"& cod &"', dtGM = GETDATE(), userGM = "& session("codusuario") &" where codorcamento=" & codorcamento & " and codfrente like '"& codfrente &"%00' and len(codfrente)=8"
    end if
    
'Se for grupo
elseif ((right(request("codfrente"),6) <> "000000") and (right(request("codfrente"),4) = "0000")) then
    if Len(codgrupo) = 3 then
        SQL = "UPDATE OrcamentoFrente SET GrpMercad='"& cod &"', dtGM = GETDATE(), userGM = "& session("codusuario") &" where codorcamento=" & codorcamento & " and codfrente like '"& codgrupo &"%00' and len(codfrente)=7"
    else
        SQL = "UPDATE OrcamentoFrente SET GrpMercad='"& cod &"', dtGM = GETDATE(), userGM = "& session("codusuario") &" where codorcamento=" & codorcamento & " and codfrente like '"& codgrupo &"%00' and len(codfrente)=8"
    end if
    
else
        'Se for subgrupo
        SQL = "UPDATE OrcamentoFrente SET GrpMercad='"& cod &"', dtGM = GETDATE(), userGM = "& session("codusuario") &" where codorcamento=" & codorcamento & " and codfrente = '" & request("codfrente") & "'"

end if


conn.Execute(SQL)

%>



