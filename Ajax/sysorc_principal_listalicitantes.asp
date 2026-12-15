<!--#include virtual="spohana/include/ASPTimeOut.inc" -->
<!--#include virtual="spohana/include/DBConnect.inc"-->

<%

Server.ScriptTimeout=950000000
conn.CommandTimeout=950000000

Sub delay(nSegundos)
 
if not isnumeric(nSegundos) then exit sub 

Dim Data, hora, minuto, segundo, qMinutos, Final

Data = Date
hora = Hour(Now)
minuto = Minute(Now)
segundo = Second(Now)

if ((segundo + nSegundos) >= 60) then
  qMinutos = (segundo + nSegundos) \ 60
  segundo = (segundo + nSegundos) - qMinutos*60
  minuto = minuto + qMinutos
else
  segundo = segundo + nSegundos
end if

Final = CDate(Data & " " & hora & ":" & minuto & ":" & segundo) 

while Final > Now
wend

End Sub 
%>

    <% if request("tipo") = "relat" then%>
        <% 
            SQL = "select id, razao_social, status from SysOrcLicitante where id_licitacao=" & request("codLicitacao") & " order by razao_social"
            Set licsRs = Server.CreateObject("ADODB.Recordset")
            Set licsRs = CONN.Execute(SQL) 
        %>
        
        <div align="center">
            <select name="CodLicitante" onchange="javascript:if (this.value > 0) { window.open(document.getElementById('page').value + '?codLicitacao=' + document.getElementById('edidLicita').value + '&codLicitante=' + this.value) }">
                <option value="0">Escolha o fornecedor para abrir o relatório</option>
        				<% Do While not licsRs.Eof %>
        				
          							<option value="<% =licsRs("id") %>">
         									  <% if licsRs("status") = 2 then
         									        response.write(">> " & left(licsRs("razao_social"),50))
                               else
                                  response.write("&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" & left(licsRs("razao_social"),50))
                               end if 
                             
                            %>
        					      </option>
        
        				<%
                   licsRs.MoveNext 
        				   Loop
                %>
        		</select>
        		<br><br><h6><b>Obs.:</b> O fornecedor vencedor está marcado com ">>"</h6>
    		</div>
    		
    <% elseif request("tipo") = "exclicit" then%>
        <% 
            SQL = "select id, razao_social, status from SysOrcLicitante where id_licitacao=" & request("codLicitacao") & " order by razao_social"
            Set licsRs = Server.CreateObject("ADODB.Recordset")
            Set licsRs = CONN.Execute(SQL) 
        %>
    
        <div align="center">
            <select name="CodLicitante" id="CodLicitante" onchange='javascript:if (this.value > 0) { $("#Excluir").modal("show"); }'>
                <option value="0">Escolha o fornecedor para exclusão</option>
        				<% Do While not licsRs.Eof %>
        				
          							<option value="<% =licsRs("id") %>">
         									  <% if licsRs("status") = 2 then
         									        response.write(">> " & left(licsRs("razao_social"),50))
                               else
                                  response.write("&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" & left(licsRs("razao_social"),50))
                               end if 
                             
                            %>
        					      </option>
        
        				<%
                   licsRs.MoveNext 
        				   Loop
                %>
        		</select>
        		
        		<br><br><h6><b>Obs.:</b> O fornecedor vencedor está marcado com ">>"</h6>
        		
    		</div>
            
    
    <% elseif request("tipo") = "xls" then%>
        <% 
            SQL = "select id, razao_social, status from SysOrcLicitante where id_licitacao=" & request("codLicitacao") & " order by razao_social"
            Set licsRs = Server.CreateObject("ADODB.Recordset")
            Set licsRs = CONN.Execute(SQL) 
        %>
    
        <div align="center">
            <select name="CodLicitante" id="CodLicitante" onchange='javascript:if (this.value > 0) { exportaLicitt(<%=request("codLicitacao")%>,document.getElementById("CodLicitante").value); }'>
                <option value="0">Escolha o fornecedor para exportação</option>
        				<% Do While not licsRs.Eof %>
        				
          							<option value="<% =licsRs("id") %>">
         									  <% if licsRs("status") = 2 then
         									        response.write(">> " & left(licsRs("razao_social"),50))
                               else
                                  response.write("&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" & left(licsRs("razao_social"),50))
                               end if 
                             
                            %>
        					      </option>
        
        				<%
                   licsRs.MoveNext 
        				   Loop
                %>
        		</select>
        		
        		<br><br><h6><b>Obs.:</b> O fornecedor vencedor está marcado com ">>"</h6>
        		
    		</div>
    		
    		
    <% elseif ((request("tipo") = "mudaStatusLicit") or (request("tipo") = "verifFechaLicit")) then%>
    		
    		<div align="center">
    		
        		<form name="form" method="post" action="sysorc_muda_status_licitante_salva.asp">
    
                    <table width="95%" border="0" class="table table-sm table-bordered table-hover">
                          <thead>
                              <tr style="background-color:#396da0;color : fff">
                                  <td align="center" width="35%">NOME FANTASIA</td>
                                  <td align="center" width="35%">RAZÃO SOCIAL</td>
                                  <td align="center" width="15%">CNPJ</td>
                                  <td align="center" width="15%">STATUS</td>
                              </tr>
                          </thead>
                    
                          <%
                          Sql = "Select * from sysOrcLicitante where id_licitacao="& request("codLicitacao") &" order by nome_fantasia"
                          Set rs = Conn.Execute(Sql)
                          
                          
                          if rs.eof then
                          %>
                    
                                <tr>
                                    <td align="center" colspan="4">Nenhum fornecedor encontrado</td>
                                </tr>
                                      
                          <% end if %>
                          
                          
                          <%
                          contLics=0
                          faltaCodSAP=0
                          
                          do while not rs.eof
                              contLics = contLics + 1
                          %>
                                <input type="hidden" name="CodLicitante" value="<%= rs("id") %>">
                                
                                    <tr style="font-size:14px;">
                                        <td align="left"><%= rs("nome_fantasia") %></td>
                                        <td align="left"><%= rs("razao_social") %></td>
                                        <td align="center"><%= rs("cgc") %></td>
                                        
                                        <%if rs("PlanOK") then
                                                faltaCodSAP=1
                                            %>
                                                <td align="center">
                                                    <select name="status" id="s<%=contLics%>" onchange="teste(this);">
                                                        <%
                                                        Sql = "Select * from SysorcStatusLicitante where manual =1 order by descricao"
                                                        set rs1 = Conn.Execute(Sql)
                                                        
                                                        response.write "<option value=null"
                                                        
                                                        if rs("status")="" or isnull(rs("status")) then
                                                          response.write " selected"
                                                        end if
                                                        
                                                        response.write ">Não Analisado</option>" 
                                                        
                                                        do while not rs1.eof
                                                           response.write "<option value="& rs1("Status")
                                                           
                                                           if rs1("status")=rs("status") then
                                                            response.write " selected"
                                                           end if
                                                           
                                                           response.write " razao='" & rs("razao_social") & "'>" & rs1("descricao") &"</option>"
                                                           rs1.movenext
                                                        loop
                                                        
                                                        rs1.close
                                                        set rs1 = nothing
                                                        %>
                                                    </select>
                                                </td>
                                            <%else
                                            
                                                    faltaCodSAP=0
                                                    
                                                    'Verifica se os códigos SAP foram carregados
                                                    if request("VerifPlanOK") = 0 then
                                                    
                                                        Conn.Execute( "exec verificaExistCodSAPHANA " & request("codLicitacao") & "," & rs("id") ) 

                                                        'Recarregar tela
                                                        'Response.Write "<script>alert('teste');listaLicitt_exec(" & request("codLicitacao") & ", 'mudaStatusLicit', '', 'Mudança de Status de Fornecedor',1);</script>"
                                                        %>
                                                            
                                                            <td align="center">
                                                                Existem serviços não cadastrados no SAP.
                                                                <br>
                                                                <button type="button" class="btn btn-warning btn-sm" onclick="listaLicitt_exec(<%=request("codLicitacao")%>, 'mudaStatusLicit', '', 'Mudança de Status de Fornecedor',1);">Verificar</button>
                                                                <!-------------
                                                                <a href="sysorc_exporta_ms.asp?CodLicita=<%=request("codLicitacao")%>&CodLicitt=<%=rs("id")%>">Exportar lista</a>
                                                                -------------->
                                                            </td>
                                                            
                                                        <%
                                                    else
                                                        %>
                                                            <td align="center">
                                                                Serviços ainda não cadastrados no SAP.
                                                            </td>
                                                        <%
                                                    end if 
                                                    
                                                %>
                                                
                                            <%end if%>
                                    </tr>
                          <%
                           rs.movenext
                          loop
                          rs.close
                          set rs = nothing
                          %>
                          
                          <thead>
                              <% if faltaCodSAP = 1 then%>  
                                <tr>
                                    <td colspan="4" align="center">
                                        <button type="submit" class="btn btn-success">Alterar  status dos fornecedores</button>
                                    </td>
                                </tr>
                              <% end if %>
                          </thead>
                          
                    </table>
                    
            </form>
    		
    		</div>
    		
    <% elseif request("tipo") = "planlicit" then%>
        <% 
            SQL = "select id, razao_social, status from SysOrcLicitante where id_licitacao=" & request("codLicitacao") & " order by razao_social"
            Set licsRs = Server.CreateObject("ADODB.Recordset")
            Set licsRs = CONN.Execute(SQL) 
        %>
    
        <div align="center">
        
            <select name="tipoImprLicitt" id="tipoImprLicitt" onchange="javascript:if (document.getElementById('CodLicitante').value > 0) { window.open(document.getElementById('page').value + '?Dados=' + document.getElementById('dadosLicita').value.replace(/&/g,'') + '&codLicitante=' + document.getElementById('CodLicitante').value + '&tipo=' + document.getElementById('tipoImprLicitt').value) }">
                <option value="Resumo" selected>Resumo</option>
  							<option value="Planilha">Planilha</option>
  							<option value="Frente">Frente</option>
  							<option value="Grupo">Grupo</option>
  					</select>
  					                                                                                                                                                                                                                                   
  					
            <select name="CodLicitante" id="CodLicitante" onchange="javascript:if (this.value > 0) { window.open(document.getElementById('page').value + '?Dados=' + document.getElementById('dadosLicita').value.replace(/&/g,'') + '&codLicitante=' + document.getElementById('CodLicitante').value + '&tipo=' + document.getElementById('tipoImprLicitt').value) }">
                <option value="0">Escolha o fornecedor para abrir o relatório</option>
        				<% Do While not licsRs.Eof %>
        				
          							<option value="<% =licsRs("id") %>">
         									  <% if licsRs("status") = 2 then
         									        response.write(">> " & left(licsRs("razao_social"),50))
                               else
                                  response.write("&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;" & left(licsRs("razao_social"),50))
                               end if 
                             
                            %>
        					      </option>
        
        				<%
                   licsRs.MoveNext 
        				   Loop
                %>
        		</select>
        		
        		<br><br><h6><b>Obs.:</b> O fornecedor vencedor está marcado com ">>"</h6>
        		
    		</div>
    		
    		
    <% end if %>
    
    