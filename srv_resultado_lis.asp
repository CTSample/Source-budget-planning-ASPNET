<!--#include file="include/DBConnect.inc"-->

<html>
<head>
<title></title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>


</head>

<body>

    <%Session("menu") = "Serv"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 95%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Pesquisa de Serviços
        </div>
        
        <br>
        
        
        <div class="overflow-scroll" style="width: 100%;height: 78%;" align="center">
		
              <table border="1" class="table table-bordered table-hover">
          		<%	
          		
              'sql = "SELECT s.codServicoSiiS as codservico, s.codServico as codservicoANTIGO, s.Nome, s.DescrSiiS, s.tiposervico, s.regula, s.regula2, s.esptec, u.nome UnidadeMedida, Right(ps.AnoMes,2)+'/'+Left(ps.AnoMes,4) as i0, ps.AnoMes, format(ps.PrecoUnitario, 'N', 'pt-br') as PrecoUnitario, ps.imprimir FROM Servico s INNER JOIN UnidadeMedida u ON s.codUnidadeMedida = u.codUnidadeMedida INNER JOIN PrecoServico ps ON s.CodServico = ps.CodServico and ps.AnoMes="& Request("i0") &" WHERE (not ps.codaprovador is null) and ps.imprimir=1"
               sql = "SELECT CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.codservicoANTIGO, s.DescrCompleta, s.DescrSiiS, s.regula, s.esptec, s.tiposervico, u.nome UnidadeMedida," 
                sql = sql + " Right(ps.AnoMes,2)+'/'+Left(ps.AnoMes,4) as i0, ps.AnoMes, format(ps.PrecoUnitario, 'N', 'pt-br') as PrecoUnitario, ps.imprimir" 
                sql = sql + " FROM Banco.dbo.Servicos s" 
                sql = sql + " INNER JOIN Banco.dbo.Servicos_SubGrupo sg ON s.codsubgrupo=sg.codsubgrupo"
                sql = sql + " INNER JOIN Banco.dbo.UnidadeMedida u ON s.codUnidadeMedida = u.codUnidadeMedida" 
                sql = sql + " INNER JOIN Banco.dbo.PrecoServico ps ON s.CodServico = ps.CodServico and ps.AnoMes=" & Request("i0")
                sql = sql + " INNER JOIN Banco.dbo.FechamentoMes f ON f.anomes = ps.anomes"
                'sql = sql + " WHERE (not ps.codaprovador is null) and ps.imprimir=1 and s.Status=2"      
                sql = sql + " WHERE f.status='F' and ps.imprimir=1 and s.Status=2"
                                       
          		If Trim(Request("codigo")) <> "" Then
          			sql = sql + " AND s.codServico = "& Right(Trim(Request("codigo")),8)
          		end if                                                                     
          		
          		If Trim(Request("nome")) <> "" Then
          			sql = sql + " AND s.DescrCompleta like '%"& Trim(Request("nome")) &"%' COLLATE Latin1_General_CI_AI"
          		end if
          		
          		If Trim(Request("filtro")) <> "" Then
          			sql = sql + " AND s.DescrCompleta like '%"& Trim(Request("filtro")) &"%' COLLATE Latin1_General_CI_AI"
          		end if
          		
          		'If (Trim(Request("tiposervico")) <> "") and (Trim(Request("tiposervico")) <> "0") Then
          	'		sql = sql + " AND s.tiposervico = "& Trim(Request("tiposervico"))
          		'end if
                 
                If (Trim(Request("SGServ")) <> "") and (Trim(Request("SGServ")) <> "0") then
          			sql = sql + " AND s.CodSubGrupo = " & Trim(Request("SGServ"))
                elseif (Trim(Request("TipoServico")) <> "") and (Trim(Request("TipoServico")) <> "0") then
                    sql = sql + " AND sg.CodGrupo = " & Trim(Request("TipoServico"))
          		end if              
              
              'sql = sql + " AND NOT S.CODSERVICOSIIS IS NULL order by s.codServico"
              sql = sql + " order by s.codServico"
          
          		
          		'------------------------------------------------------
          		    
          			Set RSServicos = Conn.Execute(sql)
                
          		%>             <%'=sql%>
                
                <thead>   
                      <tr style="background-color:#396da0;color: white;font-weight: 600;position: sticky;top: 0;"> 
                          <td align="center" width="10%"> 
                              Núm. do Preço
                          </td>
                          <td align="left" width="40%"> 
                              Descrição 
                          </td>
                          <td align="center" width="15%"> 
                              Data i0 
                          </td>
                          <td align="center" width="7%">
                              Unid. Med.
                          </td>
                          <td align="center" width="14%">
                              Preço
                          </td>
                          <td align="center" width="7%">
                              Esp. Tec.
                          </td>
                          <td align="center" width="7%">
                              Reg.
                          </td>
                      </tr>
                  </thead>
                                                              
          		<% If Not RSServicos.EOF Then 
          		
          			Do While Not RSServicos.EOF
          		%>
                  
                  
                  <tbody>  
          	      <tr valign="top" bgcolor="#FFFFFF" bordercolor="#000099">
                     
                          <td align="center">
                                <a href="srv_preco_pes.asp?codServico=<% =RSServicos("codServico") %>&i0=<% =RSServicos("AnoMes") %>&ca=<%=RSServicos("codServicoantigo")%>"><% =RSServicos("codServico") %></a>
                    			</td>
                    			
                          <td>
              				           <% =RSServicos("DescrCompleta") %> <BR>
              				           <b>SiiS:&nbsp;</b><% =RSServicos("DescrSiiS") %> 
                          </td>
                          
                        <td align="center">
                        					<% =RSServicos("i0") %>
                        </td>
                        
                        <td align="center">
                      				<% =RSServicos("UnidadeMedida") %>
                        </td>	
                        		
                        <td align="right">
                    				<% If RSServicos("PrecoUnitario") <> "" Then %>
                    					<% =RSServicos("PrecoUnitario") %></a>
                    				<% Else %>
                    					0,00
                    				<% End If%>
                        </td>   
                           
                        <td align="center" valign="middle">
                            <% if RSServicos("esptec") <> "" then %>
                                <a href="et_download.asp?<%'' ="arquivo=" & RSServicos("esptec") %>&i0=<%'=Request("i0")%>"><img src="img/regula.gif" border="0" alt="Especificação Técnica"></a>
                            <% else %>
                                &nbsp;
                            <% end if %>
                        </td>
                        
                        <td align="center" valign="middle">
                            <% 'if RSServicos("regula2") <> "" then %>
                                <a href="regulas_download.asp?<%="arquivo=" & RSServicos("regula") %>&i0=<%=Request("i0")%>"><img src="img/regula.gif" border="0" alt="regulamentação"></a>
                            <%'' else %>
                                &nbsp;
                            <%'' end if %>
                        </td>
                    </tr>
          		<% 		
          			RSServicos.MoveNext
          			Loop
          			RSServicos.Close() %>
                    
                    </tbody>
          			
          		<%	Else
          		%>      
          	      <tr valign="top" bgcolor="#FFFFFF" bordercolor="#000099"> 
                      <td height="20" COLSPAN="6">
                      <font size="2" color="#000000" face="Arial, Helvetica, sans-serif">
          				Não existem serviços com os critérios pesquisados! </font>
          		    </td>
          		  </tr>
                  </tbody>
          		 <% End If %>
              </table>
                    
        
    </div>


               
</body>
</html>
<%
 	Conn.close
%>

<!--#include file="include/ConverteValor.inc"-->