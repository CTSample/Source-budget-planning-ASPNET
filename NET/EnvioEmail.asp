<%
Dim email
Set email = Server.CreateObject("CDO.Message")

' Configuraчуo SMTP (SEM autenticaчуo)
With email.Configuration.Fields
    .Item("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
    .Item("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "smtp_interno.sabesp.com.br" ' ou IP do SMTP
    .Item("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25
    .Update
End With

' Dados do e-mail
With email
    .From = "bancodeprecos@sabesp.com.br"
    .To = "jcesarsilva@sabesp.com.br"
    '.CC = "ndantas.vizca@sabesp.com.br"
    .Subject = "Cadastro Material Serv"
    .TextBody = "Segue a lista de serviчos para cadastramento no SAP."
    .AddAttachment Server.MapPath("download/EnvioMatServ/TesteEnvio.xlsx")
    .Send
End With

Set email = Nothing
%>