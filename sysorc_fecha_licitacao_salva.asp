<%
Response.AddHeader "cache-control", "private"
Response.AddHeader "pragma", "no-cache"
Response.ExpiresAbsolute = #January 1, 1990 00:00:01#
Response.Expires=0
response.Buffer = True
%>
<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc" -->
<html>
<head>
<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<title>Contratações</title>

</head>

<body>
        <!------------------------------------
        <div>
        <div class="nav_SPO">
                <nav class="nav nav-tabs fixed-top">
                    <a href="inicio.asp" class="nav-item nav-link">Início</a>
                    <a href="ins_criterios_pes.asp" class="nav-item nav-link">Insumos</a>
                    <a href="srv_criterios_pes.asp" class="nav-item nav-link">Serviços</a>
                    <a href="orc_principal.asp" class="nav-item nav-link">Planilhas</a>
                    <a href="sysorc_principal.asp" class="nav-item nav-link active">Licitações</a>
                    <a href="user.asp" class="nav-item nav-link">&nbsp;&nbsp;&nbsp;<img src="img/user.png" width="27px"></a>
                </nav>
            </div>
        </div>
        --------------------------------------->
        
        
        <%Session("menu") = "Lic"%>
        <!--#include file="_menu.asp"-->
        
    
        <div style="background-color:#fff;width: 50%;align:center;height: 70%;margin: auto;-webkit-border-radius:20px;">
        
            <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                Contratações
            </div>
<%
IdLic = request("codlicitacao")
nomeLic = request("lic")
valorLic = request("valor")

'---------------------------------------------------------------------------------------------------------------------------------
%>




        <%idLicita = IdLic%>
        <!--#include file="include/bloqueio_Licita.asp"-->



<%
'---------------------------------------------------------------------------------------------------------------------------------
Sql = "select * from SysOrcLicitante where status='2' and id_licitacao="& IDLic
set rs = Conn.Execute(sql)

if rs.eof then
%>
      <br><br><br><h3 align="center">Não foi possível fechar a Contratação escolhida.<br>A Contratação não possui fornecedores vencedores !</h3>
      
      <br><br>
            <div align="center">
            <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
            </div>
            
      </div>
<%
      response.end
end if

'IdVenc = rs("id")

rs.close
set rs = nothing



'--30/10/2018 - Não deixa Encerrar licitações que não tenham carregado os dois arquivos de retorno--------------------------------

sql = "select sl.Id_Licitacao, sl.Razao_Social, so.Id_Licitante from SysOrcLicitante sl left join SysOrcOrcamento so ON sl.Id_Licitacao=so.Id_Licitacao and sl.Id=so.Id_Licitante where sl.Id_Licitacao=" & IDLic & " and so.Id_Licitante is null"
set rs3 = Conn.Execute(sql)

if not rs3.eof then
%>
      
      <br><br><br><h3 align="center">Não foi possível fechar a Contratação escolhida.<br>O arquivo de retorno não foi carregado corretamente!!</h3>
      
      <br><br>
            <div align="center">
            <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
            </div>
            
      </div>
<%
      rs3.close
      set rs3 = nothing
      
      response.end
end if

'---------------------------------------------------------------------------------------------------------------------------------
        
sql = "select id from SysOrcLicitacao where id=" & IDLic & " and (TipoDocCompras = '' or TipoDocCompras is null or IncValidade is null or FimValidade is null)"
set rs2 = Conn.Execute(sql)

if not rs2.eof then
%>
      
      <br><br><br><h3 align="center">Campos Tipo, Início Valid. ou Fim Valid. não preenchidos na edição da contratação.</h3>
      
      <br><br>
            <div align="center">
            <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
            </div>
            
      </div>
<%
      rs2.close
      set rs2 = nothing
      
      response.end
end if


'---------------------------------------------------------------------------------------------------------------------------------



                                           

Sql = "select codorcamento, TipoDocCompras, CONVERT(char(10), IncValidade, 23) AS IncValidade, CONVERT(char(10), FimValidade, 23) AS FimValidade from SysOrcLicitacao where id="& IDLic
set rs_fecha = Conn.Execute(sql)
 
Sql = "update SysOrcLicitacao set fechada=1, Dt_Fechamento=getdate() where id="& IDLic
Conn.Execute(sql)

        'Seta o log-----------------------------------------------------
        Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','FECHAMENTO',"& IDLic &","& Session("codUsuario") &",'"& valorLic&" - "&nomeLic &"',getdate())"
        Conn.Execute(sql)
        '---------------------------------------------------------------                                       
                                                                                
'response.redirect "sysorc_exporta_SIIS_CADCONTRATO.asp?CodOrc=" & rs_fecha("codorcamento") & "&TipoDocCompras='"& rs_fecha("TipoDocCompras") &"'&IncValidade='"& rs_fecha("IncValidade") &"'&FimValidade='"& rs_fecha("FimValidade") &"'"

response.redirect "sysorc_criacontratoS4.asp?CodOrc=" & rs_fecha("codorcamento")


Conn.close
set Conn = nothing
%>

</div>
</body>
</html>