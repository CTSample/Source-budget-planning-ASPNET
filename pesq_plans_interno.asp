<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%IF ((session("codgrupousuario")="10") or (session("codgrupousuario")="9")) THEN%>
      
      <%
      ID = request("ID")
      NL = request("NL")
      NRC = request("NRC")
      'RC = request("RC")
      OBJ = request("obj")
      areas = request("areas")
      
      perInic = Request("perInic") & "-01"

      if Request("perFim") <> "" then
          perFim = Request("perFim") & "-" & GetLastDay("01/" & Right(Request("perFim"),2) & "/" & Left(Request("perFim"),4))
      end if
      %>
        
      <html>
            <head>
              <title></title>
              <meta http-equiv="pragma" content="no-cache">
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
                
                <%Session("menu") = "pesqInterno"%>
                <!--#include file="_menu.asp"-->
                
                <div style="background-color:#fff;width: 85%; align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
                  <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                      ADM
                  </div>
                  
                  <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;" align="center">
            
                      <form method="post" action="pesq_plans_interno.asp" name="pesq_plans_interno">
                
                          <table width="98%" border="0" cellpadding="1" cellspacing="2" bordercolordark="#0000CC" bordercolorlight="#9999FF" bordercolor="#000099">
                              <tr>
                                    <td width="30%">
                                          <table border="0" width="100%">
                                          
                                                <tr bordercolor="#000099"> 
                                                	<td height="30" width="25%"> 
                                                		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                                				  <b>ID Planilha: </b>
                                                      </font>
                                                	</td>
                                                	<td height="30" width="75%">
                                                			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                                				  <input type="text" name="ID" size="20">
                                                      </font>
                                                	</td>
                                                </tr>
                                                
                                                <tr bordercolor="#000099"> 
                                                	<td height="30" width="25%"> 
                                                		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                                				  <b>N. Contratação: </b>
                                                      </font>
                                                	</td>
                                                	<td height="30" width="75%">
                                                			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                                				  <input type="text" name="NL" size="20">
                                                      </font>
                                                	</td>
                                                </tr>
                                                
                                                <tr bordercolor="#000099"> 
                                                	<td height="30" width="25%"> 
                                                		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                                				  <b>N. RC: </b>
                                                      </font>
                                                	</td>
                                                	<td height="30" width="75%">
                                                			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
                                                				  <input type="text" name="NRC" size="10">
                                                      </font>
                                                	</td>
                                                </tr>
                                                
                                          </table>
                                    </td>
                                    
                                    <td width="70%">
                                          <table border="0" width="100%">
                                                
                                                <tr bordercolor="#000099"> 
                                                	<td height="30" width="20%"> 
                                              		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                              				  <b>Objeto: </b>
                                                      </font>
                                                	</td>
                                                	<td height="30" align="left" width="30%">
                                        				  <input type="text" name="obj" size="70"> &nbsp; 
                                                	</td>
                                                    <td align="center" valign="top" width="50%">
                                                        <b>Período</b><br>
                                                        <input type="month" min="2026-04" name="perInic" <%if perInic <> "" then%> value="<%=perInic%>"<%end if%>> a <input type="month" min="2026-04" name="perFim">
                                                    </td>
                                                </tr>
                                                
                                                <tr bordercolor="#000099">
                                                    <td height="30"> 
                                              		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
                                              				  <b>Área (/=Divisor): </b>
                                                      </font>
                                                	</td>
                                                	<td height="30" align="left">
                                        				  <input type="text" name="areas" size="70"> &nbsp; 
                                                	</td> 
                                                	<td height="30" align="right">
                                                      <button type="submit" class="btn btn-success btn-sm">Pesquisar</button>
                                                	</td>
                                                </tr>
                                                
                                          </table>
                                    </td>
                                    
                              </tr>
                          </table>
                          
                          </form>  
                          
                          
                          <%
                          
                          function GetLastDay(aDate)
                              dim intMonth
                              dim dteFirstDayNextMonth
                          
                              dtefirstdaynextmonth = dateserial(year(adate),month(adate) + 1, 1)
                              GetLastDay = Day(DateAdd ("d", -1, dteFirstDayNextMonth))
                          end function
                          
                          
                          if ((Trim(ID) <> "") or (Trim(NL) <> "") or (Trim(NRC) <> "") or (Trim(OBJ) <> "") or (Trim(areas) <> "") or ((perInic <> "") and (perFim <> ""))) then
          
          
          
          
          
                                          SQL = "SELECT * from ("
                                          SQL = SQL & " Select distinct lic.id, CAST(ABS(CHECKSUM(NEWID())) % 900000 + 100000 AS nvarchar(6))+CAST(lic.id AS nvarchar(10))+CAST(ABS(CHECKSUM(NEWID())) % 9000000 + 1000000 AS nvarchar(7)) as hash, lic.Dt_Fechamento, lic.numero, lic.RC_SiiS, lic.fechada,orc.descricao, orc.unadmin, un.nome as nomeun, lic.codunautoriz, (right(orc.datai0,2)+'/'+left(orc.datai0,4)) as datai0," 
                                          SQL = SQL & " lic.mesanoproposta, lic.ObrasSEng, orc.codorcamento, isnull(lictt.id, 0) as idlicitante,"
                                          SQL = SQL & " CASE WHEN lic.RC_SiiS is NULL THEN '0' ELSE '1' END as temnum, lic.Ativa"
                                          SQL = SQL & " from orcamento orc"
                                          SQL = SQL & " left join SysorcLicitacao lic ON lic.codorcamento=orc.codorcamento"
                                          SQL = SQL & " left join SysorcLicitante lictt ON lic.id=lictt.id_licitacao and lictt.status=2"
                                          SQL = SQL & " left join unidadenegocio un ON orc.codadmin = un.codun"
                                          SQL = SQL & " ) LICS where codorcamento=codorcamento"
                                          
                                          if NL <> "" then
                                            SQL = SQL & " and numero like '%"& NL &"%'"
                                          end if
                                          
                                          if NRC <> "" then
                                            SQL = SQL & " and RC_SiiS like '%"& NRC &"%'"
                                          end if
                                          
                                          if ID <> "" then
                                            SQL = SQL & " and codorcamento = "& ID
                                          end if
                                          
                                          'if RC <> "" then
                                          ''  SQL = SQL & " and RC_SiiS like '%"& RC &"%'"
                                          'end if
                                          
                                          if OBJ <> "" then
                                             SQL = SQL & " and descricao like '%"& OBJ &"%'"
                                          end if  
                                          
                                           'Carrega todas as origens solicitadas--------------------------------------
                                            areasX=Split(areas,"/")
                                            index = 0
                                            for each x in areasX
                                                if index = 0 then
                                                    SQL = SQL +  " AND ("
                                                    SQL = SQL +  " (nomeun LIKE '"+ x +"%')"
                                                else
                                                    SQL = SQL +  " OR (nomeun LIKE '"+ x +"%')"
                                                end if
                                            
                                                index = index + 1
                                            next
                                            
                                            if index >= 1 then
                                                SQL = SQL +  " )"
                                            end if
                                            '----------------------------------------------------------------------------
                                            
                                            
                                            '-Período--------------------------------------------------------------------
                                            if ((perInic <> "") and (perFim <> "")) then
                                               SQL = SQL + " and (Dt_Fechamento BETWEEN '" & perInic & "' and '" & perFim & "')" 
                                            end if
                                            '----------------------------------------------------------------------------
                                            
                                          
                                          SQL = SQL & pesqnum
                                          
                                             
                                          SQL = SQL & " order by Ativa desc, fechada, idlicitante, temnum,  CAST(Substring(numero,PATINDEX('%/%', numero)+1,2) AS INT) DESC,"
                                          SQL = SQL & " CAST(REPLACE(Substring(numero,1,PATINDEX('%/%', numero)-1),'.','') AS INT) DESC, codorcamento DESC"
                                          
                                          'response.write(sql)
                                          

                                          Set RS = CONN.Execute(SQL)
                                           
                                          %>
                                               
                                <div style="width: 100%;height: 80%;overflow-y: scroll;" align="center">
                                          <table border="0" bordercolor="#000099" align="center" width="100%" class="table table-sm table-bordered table-hover">
                                              <thead>
                                                  <tr align="center" valign="middle" bgcolor="#000099" style="color: #fff;font-size:13px;"> 
                                                      <td width="8%" align="center"> 
                                                            <b>Nº Licitação</b>
                                                      </td>
                                                      
                                                      <td width="6%" align="center"> 
                                                            <b>ID Planilha</b>
                                                      </td>
                                                      
                                                      <td width="10%" align="center"> 
                                                            <b>Admin</b>
                                                      </td>
                                                      
                                                      <td width="52%" align="center"> 
                                                            <b>Objeto</b>
                                                      </td>
                                                      
                                                      <td width="24%" align="center"> 
                                                            <b>Opções</b>
                                                      </td>
                                                      
                                                  </tr>
                                              </thead> 
                                              
                                          
                                          <%    
                                          Do While (not RS.Eof)    
                                          %>
                                              <tr>
                                                  <td align="center" valign="middle">
                                                      <% if IsNull(RS("numero")) then %> 
                                                            <span class="badge badge-dark" style="background-color: #f00;" data-toggle="tooltip" data-bs-placement="right" title="Somente planilha.">
                                                                  PLANILHA
                                                            </span>  
                                                      <% elseif RS("numero") = "0/00" then %>
                                                            <span class="badge badge-dark" style="background-color: #00f;" data-toggle="tooltip" data-bs-placement="right" title="Licitação cadastrada.">
                                                                SN LIC
                                                            </span>
                                                      <% else %>
                                                          <% if RS("fechada") then %>
                                                                <span class="badge badge-dark" style="background-color: #00C200;" data-toggle="tooltip" data-bs-placement="right" title="Planilha Referência (PDF)">
                                                                    <%=RS("numero")%>
                                                                </span>
                                                          <% else %>  
                                                                <%=RS("numero")%>
                                                          <% end if %>
                                                      <% end if %>
                                                  </td>
                                                  
                                                  <td align="center" valign="middle">
                                                      <%=RS("CodOrcamento")%>
                                                  </td>
                                                  
                                                  <td align="center" valign="middle">
                                                      <%=RS("nomeun")%> (<%=RS("unadmin")%>)
                                                  </td>
                                                  
                                                  <td valign="middle">
                                                      <%=RS("descricao")%>
                                                  </td>                                              
                                                  
                                                  <td valign="middle" align="center">
                                                  
                                                      <% if IsNull(RS("numero")) then %>
                                                      
                                                            <a href="javascript: window.open('sysorc_relatorio_PlanilhaREF.asp?tipo=CP&codorcamento=<% =RS("CodOrcamento") %>','_blank','');">
                                                                <span class="badge badge-dark" style="background-color: #f55;" data-toggle="tooltip" data-bs-placement="right" title="Planilha Referência (PDF)">
                                                                    REF PDF
                                                                </span>
                                                            </a>
                                                            
                                                            <a href="javascript: window.open('orc_exportaplan.asp?codorcamento=<% =RS("CodOrcamento") %>','_blank','');">
                                                                <span class="badge badge-dark" style="background-color: #00C200;" data-toggle="tooltip" data-bs-placement="right" title="Planilha Referência (Excel)">
                                                                    REF EXC
                                                                </span>
                                                            </a>
                                                            
                                                      <% else %>
                                                            
                                                            <a href="javascript: window.open('sysorc_relatorio_PlanilhaREF.asp?tipo=CP&codorcamento=<% =RS("CodOrcamento") %>','_blank','');">
                                                                <span class="badge badge-dark" style="background-color: #f55;" data-toggle="tooltip" data-bs-placement="right" title="Planilha Referência (PDF)">
                                                                    REF PDF
                                                                </span>
                                                            </a>
                                                            
                                                            <a href="javascript: window.open('orc_exportaplan.asp?codorcamento=<% =RS("CodOrcamento") %>','_blank','');">
                                                                <span class="badge badge-dark" style="background-color: #00C200;" data-toggle="tooltip" data-bs-placement="right" title="Planilha Referência (Excel)">
                                                                    REF EXC
                                                                </span>
                                                            </a> 
                                                            
                                                            &nbsp;&nbsp;&nbsp;                                               
                                                                                                                    
                                                            <% if RS("idlicitante") > 0 then %>
                                                                                                 
                                                                <a href="javascript: window.open('sysorc_relatorio_planlicit.asp?CodLicitacao=<% =RS("id") %>&CodLicitante=<% =RS("idlicitante") %>','_blank','');">
                                                                    <span class="badge badge-dark" style="background-color: #0077FF;" data-toggle="tooltip" data-bs-placement="right" title="Planilha Licitante (PDF)">
                                                                        LIC PDF
                                                                    </span>
                                                                </a>
                                                                
                                                                <a href="javascript: window.open('sysorc_exporta_licitante4.asp?CodLicitacao=<% =RS("id") %>&CodLicitante=<% =RS("idlicitante") %>','_blank','');">
                                                                    <span class="badge badge-dark" style="background-color: #FF9759;" data-toggle="tooltip" data-bs-placement="right" title="Planilha Licitante (Excel)">
                                                                        LIC EXC
                                                                    </span>
                                                                </a>
                                                                
                                                            <% end if %>
                                                      <% end if %>
                                                                                              
                                                      <% if not IsNull(RS("id")) then %>
                                                            <a href="javascript: window.open('NET/pagina.aspx?h=<%=RS("hash")%>','_blank','');">
                                                                <span class="badge badge-dark" style="background-color: #0077FF;" data-toggle="tooltip" data-bs-placement="right" title="Mercado Eletrônico (Excel)">
                                                                    ME
                                                                </span>
                                                            </a>
                                                      <% end if %>
                                                      
                                                  </td>
                                                  
                                              </tr>
                                          
                                          
                                          <%
                                          RS.MoveNext
                                          Loop  
                              
                              		 
                              
                                          RS.Close()
                                          %>
                              
                              
                                          </table>
                                </div>  
                                
                                
                              
                          <% end if %>  
                          
                                    
                  
                  </div>
                  
                </div>
            
            </body>
      <html>
      
<%
  else
      Response.redirect("bemvindo.asp")
      
  end if
%>