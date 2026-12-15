<!--BLOQUEIO ACESSO NÃO AUTORIZADO-->

<!--#include file="include/ASPTimeOut.inc" -->

<html>
<head>
<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<title></title>

</head>

<body>

        <%Session("menu") = "Lic"%>
        <!--#include file="_menu.asp"-->
    
        <div style="background-color:#fff;width: 50%;align:center;height: 70%;margin: auto;-webkit-border-radius:20px;">
        
            <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                Licitações
            </div>

            <div style="background-color:#fff;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
                  <br><br><br><br><br>
                	<div align="center">
                		  <h3><b>VOCÊ NÃO ESTÁ AUTORIZADO A ABRIR OU ALTERAR ESTA LICITAÇÃO!!!</b></h3>
                  </div>
                	
            </div>
        
        </div>
  
</body>
