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
    
    '06/09/2017 - Verifica se já existe licitação cadastrada com o número da RC 
    Set RS2 = Server.CreateObject("ADODB.Recordset")
    'Set RS2 = Conn.Execute("select RC_SiiS from SysOrcLicitacao where CAST(RC_SiiS as bigint) = (select CAST(RC_SiiS as bigint) from SysOrcLicitacao where Id="& idLicita &" and not RC_SiiS is null) and Id<>" & idLicita)
    Set RS2 = Conn.Execute("select RC_SiiS from SysOrcLicitacao where RC_SiiS = (select RC_SiiS from SysOrcLicitacao where Id="& idLicita &" and not RC_SiiS is null and not RC_SiiS='0000000000') and Id<>" & idLicita)
    
    if Not RS2.eof then
    
        RS2.Close
        set RS2 = nothing
        
        %>
        
        <script>
        alert("Não foi possível reativar a Licitação escolhida. Existe outra licitação utilizando o mesmo número de RC SiiS!");
        //window.opener.location.reload(false);
        //window.close();
        </script>
        
        <%
        
    else
    
        Sql = "update SysOrcLicitacao set Ativa=1 where id="& idLicita
        Conn.Execute(sql)
        
        'Seta o log-----------------------------------------------------
        Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','REATIVAÇÃO',"& idLicita &","& Session("codUsuario") &",'',getdate())"
        Conn.Execute(sql)
        '---------------------------------------------------------------
        
        Conn.close
        set Conn = nothing
        
        response.redirect("sysorc_principal.asp")
        
    
    end if
    
    
%>


</body>
</html>