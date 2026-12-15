<%@ Language=VBScript %>
<HTML>
<HEAD>
<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
</HEAD>
<BODY>
<%

Id_licitacao=Request.Form("idLicitaEdicao")
MesAnoProposta=Request.Form("edProposta")
checkobras=Request.Form("checkobras")
chkobras=0

if checkobras = "on" then
     chkobras = 1
  else
     chkobras = 0   
  end if

AltUnAutoriz=Request.Form("AltUnAutoriz")
if AltUnAutoriz = "" then
    AltUnAutoriz = 0
end if
AltUnAutorizText=Request.Form("AltUnAutorizText")
NumLicit = Request.Form("edNLicita")
NumRC = Right("0000000000" & Request.Form("edNRC"),10)

if Request.Form("edNME") = "" then 
    NME = null
else
    NME = Request.Form("edNME")
end if

tipoCompras = Request.Form("edTipoCompras")
InicValid = Request.Form("edInicValid")
FimValid = Request.Form("edFimValid")
           
i = 1
nLicita = ""
Do While i < Len(NumLicit)

    if ((Mid(NumLicit,i,1) <> "0") and (Mid(NumLicit,i,1) <> ".")) then
        nLicita = Mid(NumLicit,i,Len(NumLicit))
        Exit Do
    end if
    
    i = i + 1
Loop


%>

<!--#include file="include/ASPTimeOut.inc" -->
<!-- #include file = "include/DBConnect.inc"-->

        <%idLicita = Id_licitacao%>
        <!--#include file="include/bloqueio_Licita.asp"-->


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
    
        <div style="background-color:#fff;width: 60%;align:center;height: 70%;margin: auto;-webkit-border-radius:20px;">
        
            <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                Licitações
            </div>
            
            <br><br><br><br>
            
<%

'30/03/2023 - Verifica se é Obras e se tem unid. de medida Verba
if chkobras = 1 then

    Set RS3 = Server.CreateObject("ADODB.Recordset")
    Set RS3 = Conn.Execute("select codorcamento from ServicoEspecial where CodUnidadeMedida=332 and CodOrcamento=(select codorcamento from sysorclicitacao where id="& Id_Licitacao &")")
    'Set RS3 = Conn.Execute("select RC_SiiS from SysOrcLicitacao where RC_SiiS = '"& NumRC &"' and Id<>" & Id_Licitacao)
    if Not RS3.eof then
        RS3.Close()
        Conn.Close()
        %>
        
            <h4 align="center">Não é possível alterar a licitação para "Obras e Serv. de Engenharia", pois existem serviços que utilizam a unidade de medida "VERBA"!</h4>
            
            <br><br>
            <div align="center">
            <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
            </div>
            
            </div>
        
        <%
        Response.End    
    end if  
    
    RS3.Close() 
     
end if


'06/09/2017 - Verifica se já existe licitação cadastrada com o número da RC 
if ((NumRC <> "") and (NumRC <> "0000000000")) then

    Set RS2 = Server.CreateObject("ADODB.Recordset")
    Set RS2 = Conn.Execute("select RC_SiiS from SysOrcLicitacao where RC_SiiS = '"& NumRC &"' and Id<>" & Id_Licitacao)
    
    if Not RS2.eof then
        
        Rs2.Close()
        Conn.Close()
        %>
        
            <h3 align="center">Este número de RC já está cadastrado em outra licitação!</h3>
            
            <br><br>
            <div align="center">
            <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
            </div>
            
            </div>
        
        <%
        Response.End
        'response.redirect("sysorc_alt_licitacao.asp?selecionaLicitAlt=" & Id_Licitacao & "&RC=T")
    
    end if

end if


if ((NumLicit <> "") and (NumLicit <> "000.000/00-00")) then

    Set RS2 = Server.CreateObject("ADODB.Recordset")
    Set RS2 = Conn.Execute("select numero from SysOrcLicitacao where numero = '"& NumLicit &"' and Id<>" & Id_Licitacao)
    
    if Not RS2.eof then
        
        Rs2.Close()
        Conn.Close()
        %>
        
            <h3 align="center">Este número de Licitação já está cadastrado em outra licitação!</h3>
            
            <br><br>
            <div align="center">
            <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
            </div>
            
            </div>
        
        <%
        Response.End
        'response.redirect("sysorc_alt_licitacao.asp?selecionaLicitAlt=" & Id_Licitacao & "&RC=T")
    
    end if
    
    
    if Mid(nLicita,1,1) = "/" then
        %>
        
            <h3 align="center">Número de Licitação é inválido!</h3>
            
            <br><br>
            <div align="center">
            <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
            </div>
            
            </div>
        
        <%
        Response.End
    end if

end if


	
  'if ((NumLicit = "") or (NumLicit = "000.000/00-00")) and NumRC = "" then
  ''    Conn.Execute("update sysorclicitacao set numero='0/00', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &", ObrasSEng="& chkobras &", ReqME='"& NME &"' where Id="& Id_licitacao)
      'response.write("update sysorclicitacao set numero='0/00', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &" where Id="& Id_licitacao)
  'elseif NumRC = "" then
  ''    Conn.Execute("update sysorclicitacao set numero='"& nLicita &"', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &", ObrasSEng="& chkobras &", ReqME='"& NME &"' where Id="& Id_licitacao)
      'response.write("update sysorclicitacao set numero='"& NumLicit &"', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &" where Id="& Id_licitacao)
  'elseif ((NumLicit = "") or (NumLicit = "000.000/00-00")) then
  ''    Conn.Execute("update sysorclicitacao set numero='0/00', RC_SiiS='"& NumRC &"', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &", ObrasSEng="& chkobras &", ReqME='"& NME &"' where Id="& Id_licitacao)
      'response.write("update sysorclicitacao set numero='0/00', RC_SiiS='"& NumRC &"', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &" where Id="& Id_licitacao)
  'else
  ''    Conn.Execute("update sysorclicitacao set numero='"& nLicita &"', RC_SiiS='"& NumRC &"', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &", ObrasSEng="& chkobras &", ReqME='"& NME &"' where Id="& Id_licitacao)
      'response.write("update sysorclicitacao set numero='"& nLicita &"', RC_SiiS='"& NumRC &"', MesAnoProposta='"& MesAnoProposta &"', CodUNAutoriz="& AltUnAutoriz &" where Id="& Id_licitacao)
  'end if
 
 
  'if InicValid = "" then
  'else                                                      
  'end if
  
  Conn.Execute("update sysorclicitacao set MesAnoProposta=MesAnoLicitacao, TipoDocCompras='"& tipoCompras &"', IncValidade=NULLIF('"& InicValid &"',''), FimValidade=NULLIF('"& FimValid &"',''), CodUNAutoriz="& AltUnAutoriz &", ObrasSEng="& chkobras &", ReqME='"& NME &"' where Id="& Id_licitacao) 
     
  
  
  'Seta o log-----------------------------------------------------
  Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','EDIÇÃO',"& Id_licitacao &","& Session("codUsuario") &",'"& "N.Lic.(" &NumLicit& ") " & "N.RC(" &NumRC& ") " & "Data Prop.(" &MesAnoProposta& ") " & "Un. Autor.(" &AltUnAutorizText& ") " & "Nº ME(" & NME & ")',getdate())"
  Conn.Execute(sql)
  '---------------------------------------------------------------
  

	
Conn.Close()

'response.redirect("sysorc_principal.asp?msg=Alt")
%>

    <h3 align="center">Licitação alterada com sucesso!</h3>
    
    <br><br>
    <div align="center">
    <a class="btn btn-primary" href="sysorc_principal.asp">Voltar</a>
    </div>
    
    <br> 


</div>



<script>
//window.opener.location.reload(false);
//window.close();
</script>

</BODY>
</HTML>

