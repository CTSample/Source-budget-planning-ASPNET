<!--#include virtual="spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="spohana/include/DBConnect.inc"-->

<div align="center">
    		
      <table width="95%" border="0" class="table table-sm table-bordered table-hover">
            <thead>
                <tr style="background-color:#396da0;color : fff">
                    <td align="center" width="15%">Tipo</td>
                    <td align="center" width="15%">Data</td>
                    <td align="center" width="20%">Resp.</td>
                    <td align="center" width="50%">Observações</td>
                </tr>
            </thead>
      
            <%
            Sql = "Select log.*, u.nome from log inner join usuario u ON u.codusuario=log.id_user where log.tabela='SysOrcLicitacao' and log.id_tab="& request("codLicitacao") &" order by log.data desc, log.id desc"
            Set rs = Conn.Execute(Sql)
            
            
            if rs.eof then
            %>
      
                  <tr>
                      <td align="center" colspan="4">Nenhum log encontrado</td>
                  </tr>
                        
            <% end if %>
            
            <%do while not rs.eof%>
                  
                  <tr style="font-size:14px;">
                      <td align="center"><%= rs("acao") %></td>
                      <td align="center"><%= rs("data") %></td>
                      <td align="center"><%= rs("nome") %></td>
                      <td align="center"><%= rs("motivo") %></td>
                  </tr>
            <%
             rs.movenext
            loop
            rs.close
            set rs = nothing
            %>
            
      </table>
            
</div>