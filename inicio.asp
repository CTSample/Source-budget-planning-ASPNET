<%
  if Trim(Session("CodUsuario")="") then Response.Redirect("default.asp") end if  
    
	Response.Expires= 0
	'Session("codUsuario") = ""
	'Session("codUN") = ""
	'Session("UnidadeNegocio") = ""
	'Session("Error")=""
%>
<html>
<head>
<title>SPO - Sistema de Preços e Orçamentos</title>
<meta http-equiv="pragma" content="no-cache">

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>

<SCRIPT LANGUAGE="JavaScript"> 

jQuery(document).ready(function () {
  jQuery('[data-toggle="tooltip"]').tooltip();
}); 


function PosicionarDiv(e, visivel){  
var conteudo = document.getElementById("div1");
if (visivel){
  conteudo.style.top  = e.y;
  conteudo.style.left = e.x;
  conteudo.style.display = "block";
}
else{
  conteudo.style.display = "none";
}
}

function wopen_(page)
{
    window.open(page,"aviso_bec","toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no,copyhistory=no");
}
</script>


</head>

<body>
    <%if request("valid") = "fim" then%>
        response.write("<script>alert('A validade do seu acesso está expirando. O gerente da unidade deve renovar seu acesso no link AUTORIZAÇÃO (GERENTE), na página inicial do sistema.')</script>")
    <%end if%>
    
    <%Session("menu") = "Inicio"%>
    <!--#include file="_menu.asp"-->
  
    <div style="background-color:#fff;width: 50%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            SPO - Sistema de Preços e Orçamentos
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
            
            <%
              'Liberação de licitações para TOR
              IF Session("codUN") = "3680" THEN
              %>
                    <a href="sysorc_exporta_TOR.asp">Licitações liberadas para o TOR </a>
              <%    
              END IF
              %>
              
              
              <div style="background-color:#396da0; font-size:15px; color: #fff; height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                  Encargos sociais e BDI
              </div>
              
              <div>
                  <a href="encargos.asp">Encargos sociais e BDI</a>
              </div>
              
              <br>
              
              
              
              
              
              <div style="background-color:#396da0; font-size:15px; color: #fff; height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                  Downloads
              </div>
              
              <br>
              
              <div style="height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                  <a href="download/diversos/SPOFornecedor.zip?x=<%=now%>" class="btn btn-primary">Módulo Fornecedor</a>
              </div>
              <br>
              
              <div style="height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                  <a href="download/planproj/SPOProjetista.zip" class="btn btn-primary">Módulo Projetista</a>
              </div>
              <br>
              
              <div style="height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                  <a href="down_banco_proj.asp" class="btn btn-primary">Banco Mód. Projetista</a>
              </div>
              <br>
              
              
              <div style="height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                  <a href="download/diversos/Etrpcm.pdf" class="btn btn-primary" target="_blank">Esp. Técnicas e RPCM (Livrão Azul)</a>
              </div>
              
              
              
              
              <!--------------
              <div style="background-color:#396da0; font-size:15px; color: #fff; height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                    Módulo Projetista
              </div>
              
              <div>
                  <table border="0" cellpadding="0" cellspacing="0" width="100%">
                      <tr><td colspan="2">
                          O Módulo Projetista foi desenvolvido para que as
                          empresas contratadas para a elaboração de projetos
                          entreguem o produto final no padrão Sabesp,
                          evitando retrabalho.
                      </td></tr>
                      
                      <tr><td colspan="2">
                          Fica à cargo do Administrador do Contrato fornecer
                          o programa e os bancos de preços para as Projetistas, 
                          lembrando que estes só devem ser fornecidos para as
                          empresas que estiverem prestando serviços para a 
                          Sabesp. Demais informações podem ser encontradas 
                          no manual disponibilizado com o programa.
                      </td></tr>
                      
                      <tr><td colspan="2">
                          Para as empresas que não estiverem prestando 
                          serviços para a Sabesp, os Bancos de Preços de
                          Obras e Serviços de Engenharia e de Estudos, Projetos e Serviços de Apoio são vendidos.
                      </td></tr>
                      
                      <tr><td colspan="2">
                          Contato : EPC - (11)3388-7272</td></tr>
                      </td></tr>
                      
                      <tr><td colspan="2">&nbsp;</td></tr>
                      
                      <tr>
                          <td align="left">
                              <a href="download/planproj/SPOProj.zip" class="btn btn-primary">Download Módulo</a> <!--(Versão 4.0 - Atualizado em 03/05/2017)--><!--
                          </td>
                          <td align="right">
                              Bancos temporariamente indisponíveis
                          </td>
                      </tr>
                      
                  </table>
                  
              </div>
              
              ------->
              
              
              
              
              
              <br>
              
              <div style="background-color:#396da0; font-size:15px; color: #fff; height: 30px; align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                    Bancos disponíveis
              </div>
              
              <table width="620" border="0">
          		  <tr> 
          			<td>
                        Banco de Preços de Obras e Serviços	de Engenharia - 06/2026
                    </td>
          		  </tr>
                  <tr> 
          			<td>
                        Banco de Preços de Serviços Operacionais - 06/2026
                    </td>
          		  </tr>
          		  <tr> 
          			    <td>
                        Banco de Preços de Recuperação de Estruturas - 06/2026
                    </td>
          		  </tr>
          		  <tr> 
          			  <td>
                        Banco de Preços para Estudos, Projetos e Serviços de Apoio - 06/2026
                        <a href="javascript:wopen_('include/Banco_Estudos_Proj_Apoio.pdf')"> <img border = 0 src="img/atencao.gif"> </a>
                  </td>
          		  </tr>
          		  </tr>
          		</table>
              
        </div>
        
    </div>
    
    
              
  
</body>

</html>