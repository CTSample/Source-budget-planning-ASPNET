<html>
<head>
<title>Desconectado por inatividade</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">

</head>

<body>

    <%Session("menu") = "Inicio"%>
    <!--#include file="_menu.asp"-->
    
    
    

    <div style="background-color:#fff;width: 50%;align:center;height: 60%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 10px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            <!-----Desconexão por inatividade-->
            Conexão
        </div>
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
              <br><br>
              <div align="center">
                  <h3><b>Você não está conectado.</b></h3>
                  
                  <br><br><br>
                  
                  <a href="default.asp" target="_top" class="btn btn-primary btn-md">Entre no sistema</a>
              </div>
              
        </div>
        
    </div>


</body>
</html>	
