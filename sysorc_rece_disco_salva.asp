<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = False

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
            Licitações
        </div>
        
        
        <div style="background-color:#fff;padding: 20px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">


                <%
                Licita = request("idLicitaRecebArqs")
                numLicita = request("numLicitaRecebArqs")
                
                
                Function receberLIC
                
                Cgc = ""
                Nome_Fantasia = ""
                Razao_Social = ""
                idLicitt = 0
                
                tx = encripta(request("retornoLIC"))
                
                Id_Licitacao = clng(trim(mid(tx,1,10)))
                Cgc = trim(mid(tx,11,50))
                Nome_Fantasia = trim(mid(tx,61,250))
                Razao_Social = trim(mid(tx,311,250))
                
                TesteArqSPO = trim(mid(tx,12,22))
                
                '------------------------------------------------
                
                if Id_Licitacao > 100000 then
                 Response.write "<font face=arial><B>Esta Licitação foi gerada no SPO de testes e <br>só pode ser importada no mesmo.</font>"
                 Response.end
                end if
                
                '------------------------------------------------
                
                if CLng(Id_Licitacao) <> CLng(Licita) then
                      if TesteArqSPO = "PROGRAMA DESATUALIZADO" then%>
                          
                          <font face=arial><b>Falha na Devolução dos Arquivos.</b><br><br>Estes são os arquivos gerados pelo SPO. <br>Procure os arquivos gerados pela licitante, por padrão, eles têm os nomes "retorno.lic" e "retorno.orc"</font>
                          
                          <script>
                              var conteudo = document.getElementById("div1");
                              conteudo.style.display = "none";
                          </script>
                          
                           
                      <%else
                          Sql = "select id, numero from SysOrcLicitacao where id=" & id_licitacao
                          Set rs_verif = Conn.Execute(Sql)%>
                      
                          <font face=arial><b>Falha na Devolução do Arquivo.</b><br><br>O arquivo selecionado não pertence a esta Licitacão. <br> Pertence à licitação <%=rs_verif("numero")%>.</font>
                          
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
                  Response.write "<font face=arial><b>Falha na Devolução do Arquivo.</b><br><br>Estes são os arquivos gerados pelo SPO. <br>Procure os arquivos gerados pela licitante, por padrão, eles têm o nome de ""retorno.lic"" e ""retorno.orc""</font>"
                  Response.end
                end if
                
                '------------------------------------------------
                
                Sql = "select * from SysOrcLicitacao where id=" & id_licitacao
                Set rs = Conn.Execute(Sql)
                if rs.eof then
                 Response.write "<font face=arial><B>A Licitação não foi encontrada.<br>Problemas com o arquivo.</font>"
                 Response.end
                end if
                if rs("fechada") then
                 Response.write "<font face=arial><B>A Licitação já se encontra fechada.<br>Arquivo fora do prazo.</font>"
                 Response.end
                end if
                
                rs.close
                set rs = nothing
                
                '------------------------------------------------
                
                Sql = "Select * from SysorcLicitante where id_licitacao = "& id_licitacao &" and "
                Sql = Sql &" Cgc like '%"& Cgc &"%'"
                Set rs = Conn.Execute(Sql)
                
                if not rs.eof then%>
                 <p><%=rs("Nome_Fantasia")%></p> <br>
                 <p><font face=arial><B>Licitante já participa desta licitação.<br>Arquivos devem ser rejeitados.</font></p>
                 
                 <script>
                      var conteudo = document.getElementById("div1");
                      conteudo.style.display = "none";
                 </script>
                 
                 <%Response.end
                end if
                
                rs.close
                set rs = nothing
                
                '------------------------------------------------
                
                Sql = "insert into SysorcLicitante (Id_licitacao,Cgc,Nome_Fantasia,Razao_Social) values "
                Sql = Sql & " ("& id_licitacao &",'"& Cgc &"','"& Replace(nome_Fantasia,"'","''") &"','"& Replace(razao_social,"'","''") &"') "
                Conn.Execute(Sql)
                
                Sql = "Select @@IDENTITY AS CodLicitante"
                Set rs = Conn.Execute(Sql)
                  idLicitt = rs("CodLicitante")
                rs.close
                set rs = nothing
                
                receberLIC = idLicitt
                
                'response.write(idLicitt)
                
                
                End Function
                
                
                
                
                
                '------------------------------------------------------------------------------------------------------------------------------------------------------'
                
                
                
                
                
                Sub receberORC(CodLicitante)
                
                orc = encripta(request("retornoORC"))
                'response.write(Len(orc)& "<br>" & orc & "<br><br>")
                
                nMult = 0
                qCaract = 56
                
                id_licitacao = ""
                id_item = ""
                valor = ""
                Qtd = 0
                Tot = 0
                
                For i = 1 To Len(orc)
                
                   tx = mid(orc,(nMult*qCaract) + 1,qCaract)
                   
                   if mid(tx,1,1) = "" then
                      Exit For
                   end if
                   
                   Id_Licitacao = clng(trim(mid(tx,1,10)))
                   
                   if CLng(Id_Licitacao) <> CLng(Licita) then
                      Response.write "<font face=arial><B>Falha na Devolução do Arquivo.</font>"
                      Response.end
                    end if
                   
                   'id_item = trim(mid(tx,11,6))    
                   id_item = trim(mid(tx,11,9))
                   'valor = trim(mid(tx,17,16))
                   valor = trim(mid(tx,20,16))
                   'Qtd = trim(mid(tx,33,16))
                   Qtd = trim(mid(tx,36,16))
                   'Id_frente = trim(mid(tx,49,12))
                   Id_frente = trim(mid(tx,52,12))
                   tot = tot + (cdbl(valor)* cdbl(qtd))
                   
                   'Response.write(id_item & " - " & valor & " - " & Qtd & " - " & Id_frente & " - " & "<br>")
                   
                   Sql = "insert into SysorcOrcamento (Id_licitacao,id_licitante,CodServico,CodFrente,Valor,Coeficiente) values "                 
                   Sql = Sql & " ("& id_licitacao &","& CodLicitante &",'"& right(id_item,6) &"',"& id_frente-Right(id_frente,2) &","& replace(valor,",",".") &","& replace(Qtd,",",".") &") "
                   'Conn.Execute(Sql)
                   
                   response.write(sql & "<br>")
                   
                   nMult = nMult + 1
                   
                Next
                
                End Sub
                %>
                
                
                
                
                <%
                CodLicitt = receberLIC
                receberORC(CodLicitt)
                %>
                
                <br><br><br>
                <div align="center">
                    <h3 align="center"><b>Arquivos recebidos com sucesso.</b></h3>
                </div>
                
                <br><br>
                <div align="center">
                    <a href="sysorc_principal.asp" class="btn btn-primary btn-sm">Voltar</a>
                </div>
              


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