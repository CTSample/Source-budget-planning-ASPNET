<!--#include file="include/ASPTimeOut.inc" -->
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


<script>
function Carregando(){

        //Modal de carregamento. Coloquei assim pq dava erro no carregamento.
        var locModal = document.getElementById("Carregando");
        
        locModal.style.backgroundColor = 'rgba(0,0,0,0.5)';
        locModal.style.display = "block";
        locModal.style.paddingRight = "17px";
        locModal.className="modal fade show"; 
        
}

function Descarrega(){
    var locModal = document.getElementById("Carregando");
    locModal.style.display = "none";
    
    var divSolicita = document.getElementById("divDown");
    divSolicita.style.display = "block";
}

$(window).on("load", function(){
    Descarrega();
})


function Some(qual){  
  if (qual == "Solicita"){  
    var divSolicita = document.getElementById("divSolicita");
    divSolicita.style.display = "none";
  }else{
    var divSolicita = document.getElementById("divDown");
    divSolicita.style.display = "none";
  }

  Carregando();
  
  setInterval(function () { location.reload(); }, 15000);
  
}


function Envia(){
var janela = window.open("bancos_downloadTESTE.asp?banco=Obras");
Descarrega();
//janela.onready = Descarrega();

//janela.window.onload = function() { Descarrega(); };

$(janela.document).on("load", function(){
    Descarrega();
})

}

</script>



</head>
<body>

    <%Session("menu") = "Insu"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 50%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Download dos Relatórios dos Bancos
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
              <%
                  login = Mid(Request.ServerVariables("LOGON_USER"),inStr(Request.ServerVariables("LOGON_USER"),"\")+1,Len(Request.ServerVariables("LOGON_USER")))
                  
                  x = 1
                  
                  if x = 0 then
                    response.write("Download temporariamente indisponível.")
                    response.end
                  end if
                  
                  if InStr (login, ".") > 0 then
                     
                     Response.write("Os bancos estão disponíveis apenas para funcionários.") 
                  
                  else 
              
              
              

                                  sql = "select top 1 *, DATEDIFF(day, GETDATE(), AutorizData+5) as FimDown from DownloadBancos where codUsuario="& Session("codusuario") &" order by id desc"
                                  set bancos = Conn.Execute(sql)
                              %>
                                  
                                      <div align="center">
                                            <div>
                                                <br>
                                                Após a solicitação, <b>o superintendente receberá um e-mail</b> para efetuar a autorização do download,<br>
                                                que deverá ser efetuada através da opção "Autorização (Gerente)", na tela inicial do SPO.<br><br>
                                                
                                                O download ficará disponível por até 5 dias após a autorização.<br>
                                                Expirado o prazo, uma nova solicitação deverá ser efetuada. 
                                                
                                                <br><br>
                                                
                                                <!----<b>i0 atual = 03/2023</b><br>---->
                                            </div>
                                            
                                            <br>
                                                  
                                                   
                                            <% if bancos.eof then %>
                                            
                                                <div id="divSolicita" align="center">
                                                    <form name="fbancos" action="bancos_sql.asp">
                                                        <button type="submit" class="btn btn-primary" onclick="Some('Solicita');">&nbsp;&nbsp;&nbsp;&nbsp;Solicitar download dos bancos&nbsp;&nbsp;&nbsp;&nbsp;</button>
                                                    </form>
                                                </div>
                                                
                                            <% elseif bancos("FimDown") < 0 then %>
                                            
                                                <div id="divSolicita" align="center">
                                                    <form name="fbancos" action="bancos_sql.asp">
                                                        <button type="submit" class="btn btn-primary" onclick="Some('Solicita');">&nbsp;&nbsp;&nbsp;&nbsp;Solicitar download dos bancos&nbsp;&nbsp;&nbsp;&nbsp;</button>
                                                    </form>
                                                </div>
                                                
                                            <% elseif IsNull(bancos("FimDown")) then %> 
                                            
                                                <div class="alert alert-warning" role="alert">  
                                                    Aguardando aprovação do Superintendente
                                                </div>
                                                
                                            <% elseif bancos("Autorizado") = 0 then %> 
                                            
                                                <div class="alert alert-warning" role="alert">  
                                                    Download negado pelo aprovador
                                                </div>
                                                
                                            <% else %>
                
                                                <div id="divDown" align="center">
                                                    
                                                    <a href="bancos_download.asp?banco=Apoio" class="btn btn-primary btn-sm" onclick="Some('Down');">Estudos, Projetos e Serviços de Apoio</a>
                                                    <br><br>
                                                    <a href="bancos_download.asp?banco=Obras" class="btn btn-primary btn-sm" onclick="Some('Down');">Obras e Serviços de Engenharia</a>
                                                    <br><br>
                                                    <a href="bancos_download.asp?banco=Insumos" class="btn btn-primary btn-sm" onclick="Some('Down');">Insumos</a>
                                                    
                                                </div>
                                                
                                            <% end if %>
                                      </div>
                  
                  <%
                  end if  
                  %>
        
        </div>
        
    </div>
    
    
    <div id="destino">
    </div>
    
    
    <!-- Modal -Carregando-->
    <div class="modal fade" id="Carregando" tabindex="-1" role="dialog" aria-labelledby="Carregando" aria-hidden="true">
      <div class="modal-dialog modal-xl" role="document">
        <div class="modal-content" style="box-shadow: 0 0 0 0px black;border: none;background-color: rgb(0,0,0,0)">
          <div class="modal-body" id="divDetCarga" align="center">
                <br><br><br><br><br><br><br>
                <div class="spinner-border text-white" role="status" style="width: 5rem; height: 5rem;">
                  <span class="sr-only"></span>
                </div>
                <div style="-webkit-text-stroke-width: 0.8px;-webkit-text-stroke-color: #000;color: white;font-size: 2em;">
                    <b>Aguarde...</b>
                </div>
          </div>
        </div>
      </div>
    </div>
    
    <script>Carregando();</script>


 
</body>
</html>

