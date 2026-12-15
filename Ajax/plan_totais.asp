<!--#include virtual="/spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="/spohana/include/DBConnect.inc"-->

<%
set RS=conn.Execute( "EXEC pesPlanilha_TotaisHana " & request("CodOrcamento") )
%>

<table>
  <%While Not RS.eof%>
      <tr>
          <td>
              <%=RS("codfrente")%>
          </td>
          <td>
              <%=RS("total")%>
          </td>
      </tr>
  <%  
  RS.MoveNext
  Wend
  %>

</table>