<%
'Descrição.......: Interface com o usuário para obter os critérios de pesquisa para Insumos,
'que podem ser codigo, nome ou filtro (parte da descricao).
%>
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


<script language="JavaScript">

function wopen(page)
{
	window.submete = document.pes_insumo;
	window.campo = document.pes_insumo.codigo;
	var outraJanela =  window.open(page,"insumo","toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no,copyhistory=no");
}


function validaPesquisa()
{
	if(EstaVazio(document.pes_insumo.codigo.value) && EstaVazio(document.pes_insumo.nome.value))
	{
		alert("Você deve fornecer o nome ou o código do insumo que pretende pesquisar!");
		return false;
	}
	
	//if(!EInteiro(document.pes_insumo.codigo.value))
	//{	
	//	alert("O valor do campo \"Código\" deve ser um número inteiro!");
	//	return false;
	//}
	
	document.pes_insumo.nome.value = DuplicaCaracteres(document.pes_insumo.nome.value, "'");
	document.pes_insumo.filtro.value = DuplicaCaracteres(document.pes_insumo.filtro.value, "'");
	return true;
}


</script>

</head>

<body>

    <%Session("menu") = "Insu"%>
    <!--#include file="_menu.asp"-->
    

    <div style="background-color:#fff;width: 50%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Pesquisa de Insumos
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
            
            <form method="post" action="ins_resultado_lis.asp" name="pes_insumo">
                <div class="form-group">
                  <label for="codigo">Código do Insumo</label>
                  <input type="text" class="form-control" name="codigo" placeholder="Digite o código do insumo, ou parte dele">
                </div><br>
                
                <div class="form-group">
                  <label for="nome">Descrição do Insumo</label>
                  <input type="text" class="form-control" name="nome" placeholder="Digite uma parte da descrição do insumo">
                </div><br>
                
                <div class="form-group">
                  <label for="filtro">Filtro</label>
                  <input type="text" class="form-control" name="filtro" placeholder="Digite outra parte da descrição do insumo">
                </div><br>
                
                <div align="right">
                    <button type="submit" class="btn btn-success">Pesquisar</button>
                </div>
            </form>
            
            <hr>
            
            <!---------------
            <p><a href="bancos.asp" target="main">Download dos Relatórios dos Bancos (PDF)</a></p>
            ------------->
            
            <p><a href="download/diversos/Prefácio Insumos.pdf" target="main">Prefácio</a></p>
            
           
            
        </div>
    
    </div>
    
    



</body>
</html>
