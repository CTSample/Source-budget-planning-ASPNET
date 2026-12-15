<style>
#divLogoff {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 92%; 
        top: 0%;
        margin-left: 0px;
        margin-top: 0px;
        z-index: 2000; /* Faz com que fique sobre todos os elementos da página */
        
        
}

img{//transition: all 0.5s;}

img:hover{
            //transform: scale(1.15);
        }

</style>



<div>
    <div class="nav_SPO">
        <nav class="nav nav-tabs fixed-top" style="box-shadow: 5px 5px 5px #999;border: none;height: 45px;">
            <a class="navbar-brand" href="inicio.asp" style="height: 45px;">&nbsp;&nbsp;<img src="img/logospo1.png" style="width: 60px;"></a>
            <a href="inicio.asp" class="nav-item nav-link <%if Session("menu")="Inicio" then response.write(" active")%>" style="height: 45px;">Início</a>
            <a href="ins_criterios_pes.asp" class="nav-item nav-link <%if Session("menu")="Insu" then response.write(" active")%>" style="height: 45px;">Insumos</a>
            <a href="srv_criterios_pes.asp" class="nav-item nav-link <%if Session("menu")="Serv" then response.write(" active")%>" style="height: 45px;">Serviços</a>
            
            <%if Session("codUsuario") <> "" then%>

                <a href="orc_principal.asp" class="nav-item nav-link <%if Session("menu")="Plan" then response.write(" active")%>" style="height: 45px;">Planilhas</a>


                <%'if session("codusuario") = 1 then%>
                    <a href="cad_SE.asp" class="nav-item nav-link <%if Session("menu")="SE" then response.write(" active")%>" style="height: 45px;">Serv. Esp.</a>
                <%'end if%>


                <a href="sysorc_principal.asp" class="nav-item nav-link <%if Session("menu")="Lic" then response.write(" active")%>" style="height: 45px;">Contratações</a>
                
                
                
                <%if inStr(Session("Acessos"),"AVALIA") > 0 then%>
                    <a href="contrata_avalia.asp" class="nav-item nav-link <%if Session("menu")="Avalia" then response.write(" active")%>" style="height: 45px;">Avaliações</a>
                <%end if%>
                
                
                
                <%if ((session("codgrupousuario")="10") or (session("codgrupousuario")="9")) then%>
                    <a href="pesq_plans_interno.asp" class="nav-item nav-link <%if Session("menu")="pesqInterno" then response.write(" active")%>" style="height: 45px;">Adm Interno</a>
                <%end if%>
                
                <%if Session("codgrupousuario") = 10 then%>
                    <!--------
                    <a href="comp_principal.asp" class="nav-item nav-link <%if Session("menu")="Comp" then response.write(" active")%>" style="height: 45px;">Composições Serv. Esp.</a>
                    --------->
                    <a href="adm.asp" class="nav-item nav-link <%if Session("menu")="adm" then response.write(" active")%>" style="height: 45px;">ADM</a>
                <%end if%>
                
                <%if Session("codgrupousuario") >= 11 then%>
                    <a href="auditoria.asp" class="nav-item nav-link <%if Session("menu")="Audit" then response.write(" active")%>" style="height: 45px;">Auditoria</a>
                <%end if%>
                
                <a href="user.asp" class="nav-item nav-link <%if Session("menu")="User" then response.write(" active")%>" style="height: 45px;">&nbsp;&nbsp;&nbsp;<img src="img/user.png" width="27px">&nbsp;&nbsp;&nbsp;</a>
            <%end if%>
            
        </nav>
        
    </div>
    
</div>

<%if Session("codUsuario") <> "" then%>
    <div id="divLogoff" align="right" width="100px">
        <table border="0">
            <tr height="46px">
                <td align="center" width="100px">
                    <a href="../spo/default.asp" class="btn btn-outline-light">&nbsp;&nbsp;SAIR&nbsp;&nbsp;</a>
                </td>
            </tr>
        </table>
    </div>
<%end if%>


<script>
//$("link[rel*='icon']").attr("href", "img/icone.ico");
</script>









