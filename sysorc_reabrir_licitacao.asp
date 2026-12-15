<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<html>
<head>
<title></title>

</head>

<body>

<%
idLicita = request.form("idLicitaReabre")
Motivo = request.form("MotivoReabreLic")
%>

<!--#include file="include/bloqueio_Licita.asp"-->

    <%
    
    'Reabertura da Licitação----------------------------------------
    Sql = "update SysOrcLicitacao set Fechada=0 where id="& idLicita
    Conn.Execute(sql)
    '---------------------------------------------------------------
    'response.write(Sql & "<br>") 
    
    'Seta o log-----------------------------------------------------
    Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','REABERTURA',"& idLicita &","& Session("codUsuario") &",'"& Motivo &"',getdate())"
    Conn.Execute(sql)
    '---------------------------------------------------------------
    ''   response.write(Sql) 
        
    Conn.close
    set Conn = nothing
        
    response.redirect("sysorc_principal.asp")
    
    %>
        

</body>
</html>