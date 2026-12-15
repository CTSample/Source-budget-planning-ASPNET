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

idLicita = request("codlicitacao")

%>

<!--#include file="include/bloqueio_Licita.asp"-->

<%
    
    
        Sql = "update SysOrcLicitacao set Ativa=0 where id="& idLicita
        Conn.Execute(sql)
        
        'Seta o log-----------------------------------------------------
        Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','DESATIVAÇÃO',"& idLicita &","& Session("codUsuario") &",'',getdate())"
        Conn.Execute(sql)
        '---------------------------------------------------------------
        
        Conn.close
        set Conn = nothing
        
        response.redirect("sysorc_principal.asp")
          
%>


</body>
</html>