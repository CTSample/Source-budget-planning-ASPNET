<!--#include file="../include/DBConnect.inc"-->

<%
codun = request("codun")
//codun = 3660

sql = "select nomegerente from unidadenegocio where codun=" & codun
set RSNG = Conn.Execute(sql)
                            
'while not objRSacesso.EOF
%>

<table>
    <tr>
        <td>
            <%=RSNG("nomegerente")%>
        </td>
    </tr>
</table>
