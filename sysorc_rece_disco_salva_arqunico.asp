<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = False

'Response.CharSet = "ISO-8859-1"
'Response.CodePage = 1252

'Session.LCID = 1033

%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<!--#include file="include/upload.inc"-->
<!--#include file="include/Crypt.inc" -->

<%
Server.ScriptTimeout=3050000
conn.CommandTimeout=3050000
%>

<html>
<head>
<title>Sabesp</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

<style>


#div1 {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 55%; 
        top: 90%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000; /* Faz com que fique sobre todos os elementos da página */
}

</style>

</head>

<body>



    <%Session("menu") = "Lic"%>
    <!--#include file="_menu.asp"-->

                    <div id="div1" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
                        <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
                          <tr>
                            <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
                            <td>&nbsp;<i>Aguarde...</i></td>
                          </tr>
                        </table>                            
                    </div>
                
                
                    <div style="background-color:#fff;width: 60%;align:center;height: 70%;margin: auto;-webkit-border-radius:20px;">
                    
                        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                            Contratações
                        </div>
                        
                        
                        <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
                <%
                
                if request("erroSAP") = "S" then
                
                    %>
                        
                        <br><br><br>
                        <div align="center">
                            <h3 align="center"><b>Existem serviços não cadastros no SAP.</b></h3>
                            <br>
                            <h4 align="center"><b>Estes serviços foram enviados para cadastro.</b></h4>
                            <br>
                            <h4 align="center"><b>Quando estiverem disponíveis, a mudança de status do fornecedor estará liberada para o encerramento da contratação.</b></h4>
                        </div>
                    <%
                    
                else
                
                Licita = request("idLicitaRecebArq")
                numLicita = request("numLicitaRecebArq")
                
                
                
                
                ret = encripta(request("retornoRET"))
                
                nMult = 0
                '------------------------qCaract = 56
                '------------------------qCaract = 122
                
                Versao = 0
                
                id_licitacao = ""
                id_item = ""
                valor = ""
                Qtd = 0
                Database=""
                Fonte=""
                Custo=0
                BDI=0
                Tot = 0
                
                LC = ""
                NBS = ""
                
                For i = 1 To Len(ret)
                
                   if i = 1 then 
                   
                         '--RECEBE LIC----------------------------------------------------------------------------------
                            Cgc = ""
                            Nome_Fantasia = ""
                            Razao_Social = ""
                            idLicitt = 0
                            
                            '-----tx = encripta(request("retornoLIC"))
                            tx = ret
                            
                            Id_Licitacao = clng(trim(mid(tx,1,10)))
                            Cgc = trim(mid(tx,11,50))
                            Nome_Fantasia = trim(mid(tx,61,250))
                            Razao_Social = trim(mid(tx,311,250))
                            
                            Versao = trim(mid(tx,561,3))
                            
                            TesteArqSPO = trim(mid(tx,12,22))
                            
                            '------------------------------------------------
                                         
                            'Verifica se e a versao onde comecou o FARO
                            if Versao < 520 then
                                qCaract = 56
                            else
                                'qCaract = 122
                                'qCaract = 125
                                qCaract = 143
                            end if
                            
                            '------------------------------------------------
                                               
                            if Versao < 580 then
                            %>
                                <br><br><br>
                                <h4 align="center"><b>O arquivo foi gerado em uma versão desatualizada.</b></h4>
                                <h5 align="center">Baixe a versão atualizada na página inicial.</h5>
                                
                            <%
                                Response.end
                            end if
                            
                            '------------------------------------------------
                            
                            if Id_Licitacao > 1000000 then
                             Response.write "<font face=arial><B>Esta Contratação foi gerada no SPO de testes e <br>só pode ser importada no mesmo.</font>"
                             Response.end
                            end if
                            
                            '------------------------------------------------
                            
                            if CLng(Id_Licitacao) <> CLng(Licita) then
                                  if TesteArqSPO = "PROGRAMA DESATUALIZADO" then%>
                                      
                                      <font face=arial><b>1Falha na Devolução dos Arquivos.</b><br><br>Estes são os arquivos gerados pelo SPO. <br>Procure os arquivos gerados pela licitante, por padrão, eles têm os nomes "retorno.lic" e "retorno.orc"</font>
                                      
                                      <script>
                                          var conteudo = document.getElementById("div1");
                                          conteudo.style.display = "none";
                                      </script>
                                      
                                       
                                  <%else
                                      Sql = "select id, numero from SysOrcLicitacao where id=" & id_licitacao
                                      
                                      Set rs_verif = Conn.Execute(Sql)%>
                                  
                                      <font face=arial><b>2Falha na Devolução do Arquivo.</b><br><br>O arquivo selecionado não pertence a esta Licitacão. <br> Pertence à contratação <%=rs_verif("numero")%>.</font>
                                      
                                      <script>
                                          var conteudo = document.getElementById("div1");
                                          conteudo.style.display = "none";
                                      </script>
                                  
                                      <%rs_verif.close
                                      set rs_verif = nothing
                                  end if
                                  
                                  Response.end
                            end if
                            
                            '------------------------------------------------
                            
                            if Cgc = numLicita then
                              Response.write "<font face=arial><b>3Falha na Devolução do Arquivo.</b><br><br>Estes são os arquivos gerados pelo SPO. <br>Procure os arquivos gerados pela licitante, por padrão, eles têm o nome de ""retorno.lic"" e ""retorno.orc""</font>"
                              Response.end
                            end if
                            
                            '------------------------------------------------
                            
                            Sql = "select * from SysOrcLicitacao where id=" & id_licitacao
                            
                            Set rs = Conn.Execute(Sql)
                            
                            if rs.eof then
                             Response.write "<font face=arial><B>A Contratação não foi encontrada.<br>Problemas com o arquivo.</font>"
                             Response.end
                            end if
                            if rs("fechada") then
                             Response.write "<font face=arial><B>A Contratação já se encontra fechada.<br>Arquivo fora do prazo.</font>"
                             Response.end
                            end if
                            
                            codorcamento = rs("codorcamento")
                            
                            rs.close
                            set rs = nothing
                            
                            '------------------------------------------------
                            
                            Sql = "Select * from SysorcLicitante where id_licitacao = "& id_licitacao &" and "
                            Sql = Sql &" Cgc like '%"& Cgc &"%'"
                            
                            Set rs = Conn.Execute(Sql)
                            
                            if not rs.eof then%>
                             <p><%=rs("Nome_Fantasia")%></p> <br>
                             <p><font face=arial><B>Fornecedor já participa desta contratação.<br>Arquivos devem ser rejeitados.</font></p>
                             
                             <script>
                                  var conteudo = document.getElementById("div1");
                                  conteudo.style.display = "none";
                             </script>
                             
                             <%Response.end
                            end if
                            
                            rs.close
                            set rs = nothing
                            
                            '------------------------------------------------   
                            
                            Sql = "insert into SysorcLicitante (planOK,Id_licitacao,Cgc,Nome_Fantasia,Razao_Social,Versao) values "
                            Sql = Sql & " (0,"& id_licitacao &",'"& Cgc &"','"& Replace(nome_Fantasia,"'","''") &"','"& Replace(razao_social,"'","''") &"','"& Replace(Versao,"'","''") &"') "
                            
                            Conn.Execute(Sql)
                            'response.write(SQL & "<br>")
                            Sql = "Select @@IDENTITY AS CodLicitante"
                            
                            Set rs = Conn.Execute(Sql)
                              idLicitt = rs("CodLicitante")
                            rs.close
                            set rs = nothing
                            'idLicitt = 1
                         '----------------------------------------------------------------------------------------------
                
                
                
                   else
                
                
                
                
                         '--RECEBE ORC----------------------------------------------------------------------------------
                         
                         'Verifica se e a versao onde comecou o FARO
                         if Versao < 520 then
                            tx = mid(ret,(nMult*qCaract) + 561,qCaract)
                         else
                            tx = mid(ret,(nMult*qCaract) + 564,qCaract)
                         end if
                         
                         
                         if mid(tx,1,1) = "" then
                            Exit For
                         end if
                         
                         Id_Licitacao = clng(trim(mid(tx,1,10)))
                         
                         if CLng(Id_Licitacao) <> CLng(Licita) then
                            Response.write "<font face=arial><B>4Falha na Devolução do Arquivo.</font>"
                            
                            Response.end
                          end if
                         
                         'id_item = trim(mid(tx,11,9))    
                         id_item = CInt(Right(trim(mid(tx,11,9)),8))
                         valor = trim(mid(tx,20,16))
                         Qtd = trim(mid(tx,36,16))
                         '-----------------------Id_frente = trim(mid(tx,49,12))
                         
                         Id_frente = trim(mid(tx,52,8))    
                         
                         LC = trim(mid(tx,60,6))  
                         NBS = trim(mid(tx,66,12))
                         
                         tot = tot + (cdbl(valor)* cdbl(qtd))
                         
                         
                         'Verifica se e a versao onde comecou o FARO
                         if Versao < 520 then
                             Sql = "insert into SysorcOrcamento (Id_licitacao,id_licitante,CodServico,CodFrente,Valor,Coeficiente) values "                 
                             Sql = Sql & " ("& id_licitacao &","& idLicitt &",'"& right(id_item,6) &"',"& id_frente-Right(id_frente,2) &","& replace(valor,",",".") &","& replace(Qtd,",",".") &") "
                         else
                             'Database = trim(mid(tx,57,10))
                             'Fonte = trim(mid(tx,67,30))
                             'Custo = trim(mid(tx,97,16))
                             'BDI = trim(mid(tx,113,10))
                             
                             Database = ""
                             Fonte = ""
                             Custo = 0
                             BDI = 0
                             
                             'Sql = "insert into SysorcOrcamento (Id_licitacao,id_licitante,CodServico,CodFrente,Valor,Coeficiente,Databs,Fonte,Custo,BDI) values "                 
                             'Sql = Sql & " ("& id_licitacao &","& idLicitt &",'"& right(id_item,6) &"',"& id_frente-Right(id_frente,2) &","& replace(valor,",",".") &","& replace(Qtd,",",".") & ",'" & Database & "','" & Fonte & "'," & replace(custo,",",".") & "," & replace(BDI,",",".") & " ) "
                             
                             Sql = "insert into SysorcOrcamento (Id_licitacao,id_licitante,codservico,CodServicoNovo,CodFrente,Valor,Coeficiente,Databs,Fonte,Custo,BDI,LC116,NBS) values "                 
                             Sql = Sql & " ("& id_licitacao &","& idLicitt &",0,"& id_item &","& id_frente-Right(id_frente,2) &","& replace(valor,",",".") &","& replace(Qtd,",",".") & ",'" & Database & "','" & Fonte & "'," & replace(custo,",",".") & "," & replace(BDI,",",".") & ",'" & LC & "','" & NBS & "' ) "
                             
                         end if
                         
                         Conn.Execute(Sql)
                         'response.write(SQL & "<br>")
                         
                         nMult = nMult + 1
                   
                   
                   end if
                   
                Next
                
                
               
                    'Sql = "select * from SysOrcLicitacao where id=" & id_licitacao
                    Sql = "select distinct o.CodServicoNovo"
                    Sql = Sql & " from SysOrcOrcamento o"
                    Sql = Sql & " left join Interm_SPO_SAP i ON o.CodServicoNovo=i.CodServico and o.LC116=i.LC116 and o.NBS=i.NBS"
                    Sql = Sql & " where i.CodServico is null and o.Id_Licitacao=" & id_licitacao & " and Id_Licitante = " &  idLicitt
                    
                    Set rs_NBS = Conn.Execute(Sql)          
                    
                    if not rs_NBS.eof then       
                        Conn.Execute("update SysOrcLicitante set planOK=0 where Id_Licitacao="& id_licitacao &" and Id=" & idLicitt)
                        
                        'response.redirect("NET/geraListaMatServ.aspx?id_Licitacao=" & id_licitacao)
                        
                    %>
                    
                        <br><br><br>
                        <div align="center">
                            <h3 align="center"><b>Existem serviços não cadastros no SAP.</b></h3>
                            <br>
                            
                            <script>
                                //$.post("NET/geraListaMatServ.aspx", { id_Licitacao: "<%=id_licitacao%>" })                             
                                document.location = "NET/geraListaMatServ.aspx?id_Licitacao=<%=id_licitacao%>&id_Licitante=<%=idLicitt%>&idSPO=<%=codorcamento%>"    
                            </script>
                            
                            <!--------------
                            <a href="sysorc_exporta_ms.asp?CodLicita=<%=id_licitacao%>&CodLicitt=<%=idLicitt%>">Exportar lista</a>
                            --------------->
                        </div>
                        
                        <script>
                            var conteudo = document.getElementById("div1");
                            conteudo.style.display = "none";
                        </script>
                    <%    
                        Response.end
                    end if
                    
                        'Lista dos servicos nao cadastrados no SAP
                        ' select distinct CONCAT(Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.DescrCompleta, u.Nome as unmed, o.LC116, o.NBS
                        ' from SysOrcOrcamento o
                        ' inner join banco.dbo.Servicos s ON o.CodServicoNovo=s.CodServico
                        ' left join Interm_SPO_SAP i ON o.CodServicoNovo=i.CodServico and o.LC116=i.LC116 and o.NBS=i.NBS
                        ' inner join banco.dbo.UnidadeMedida u ON u.CodUnidadeMedida=s.CodUnidadeMedida
                        'where o.Id_Licitacao=28433 and s.Status=2 and i.CodServico is null
                        'order by s.DescrCompleta
                    
                    %>
               
            
                
                                
                <br><br><br>
                <div align="center">
                    <h3 align="center"><b>Arquivos recebidos com sucesso.</b></h3>
                </div>
                
                <br><br>
                <div align="center">
                    <a href="sysorc_principal.asp" class="btn btn-primary btn-sm">Voltar</a>
                </div>
              


              <% end if %>

        </div>

</div>


<%
Conn.close
set Conn = nothing

%>
</body>
</html>

<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>