<%@ Page Language="C#" AutoEventWireup="true" CodeFile="pagina.aspx.cs" Inherits="pagina" EnableSessionState="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>Excel</title>
</head>
<body>

<!--------
<h2>Usu�rio da sess�o:</h2>
<asp:Label ID="lblUsuario" runat="server" />
---------->


<form id="form1" runat="server">
������� <asp:Button ID="btnDownload" runat="server" Text="Baixar Excel" OnClick="btnDownload_Click" />
������� <asp:Label ID="lblMensagem" runat="server" ForeColor="Red" />
</form>


</body>
</html>
