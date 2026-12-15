<%@ Page Language="C#" AutoEventWireup="true" CodeFile="geraListaMatServ.aspx.cs" Inherits="geraListaMatServ" EnableSessionState="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>Excel</title>
</head>
<body>


<form id="form1" runat="server">
������� <asp:Button ID="btnDownload" runat="server" Text="Baixar Excel" OnClick="btnDownload_Click" />
������� <asp:Label ID="lblMensagem" runat="server" ForeColor="Red" />
</form>


</body>
</html>
