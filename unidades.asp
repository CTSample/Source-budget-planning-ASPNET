<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%IF session("codgrupousuario")="10" THEN



'Lista das unidades------------------------------------------------
SQL = "select codun, nome from UnidadeNegocio where ativa=1 order by nome"
Set RS_Unid = CONN.Execute(SQL)
'-----------------------------------------------------------------

if request("resposta") <> "" then
    response.write("<script> alert('"& request("resposta") &"') </script>")
end if

%>

<html>
<head>
  <title></title>
  <meta http-equiv="pragma" content="no-cache">
  
  <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
  <link href="estilo.css" rel="stylesheet" type="text/css">
  <script src="bootstrap/js/popper.min.js"></script>
  <script src="bootstrap/js/bootstrap.min.js"></script>
  
  <!--
  <script src="https://code.jquery.com/jquery-3.5.1.js"></script>
  -->
  
  <script src="jquery/jquery.js"></script>
  
</head>

<body>
            
<%Session("menu") = "adm"%>
<!--#include file="_menu.asp"-->

<div style="background-color:#fff;width: 50%; align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">

  <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
      ADM
  </div>


<form method="post" action="unidades_sql.asp?Tipo=Transf" name="unidades">

<div align="center">


<p style="font-size:20px;">
<b>Transferir para outra unidade</b>
</p>

<b>Origem</b>
<select name="unOrigem" style="background-color:#FAFBDC;width=10px;font-size:20px;">
    <%RS_Unid.MoveFirst%>
    <%While Not RS_Unid.eof%>
       <option value="<%=RS_Unid("codun")%>"><%=RS_Unid("Nome")%></option>
    <%  
    RS_Unid.MoveNext
    Wend
    %>
</select>

<br><br>

<b>Destino</b>
<select name="unDestino" style="background-color:#FAFBDC;width=10px;font-size:20px;">
    <%RS_Unid.MoveFirst%>
    <%While Not RS_Unid.eof%>
       <option value="<%=RS_Unid("codun")%>"><%=RS_Unid("Nome")%></option>
    <%  
    RS_Unid.MoveNext
    Wend
    %>
</select>

<br><br>

<input type="checkbox" name="cbPlan"><font face="Arial, Helvetica, sans-serif" color="#000099" size="3">Planilhas</font><br>
<input type="checkbox" name="cbLic"><font face="Arial, Helvetica, sans-serif" color="#000099" size="3">Licitações</font><br>
<input type="checkbox" name="cbUser"><font face="Arial, Helvetica, sans-serif" color="#000099" size="3">Usuários</font><br>
<br>
<button type="submit" class="btn btn-success" data-dismiss="modal">Transferir</button>

</div>

</form>


<hr>


<form method="post" action="unidades_sql.asp?Tipo=Cad" name="unidades2">
    <div align="center">
    
    <p style="font-size:20px;">
    <b>Cadastrar unidade</b>
    </p>
    
    <table border="0" width="50%">
                                    
        <tr bordercolor="#000099" height="50"> 
        	<td width="20%"> 
        		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
        				  <b>Sigla: </b>
              </font>
        	</td>
        	<td width="80%" align="left">
        			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
        				  <input type="text" name="Sigla" size="10" maxlength="50">
              </font>
        	</td>
        </tr>
        
        <tr bordercolor="#000099" height="50"> 
        	<td width="25%"> 
        		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
        				  <b>Descr. Unid.: </b>
              </font>
        	</td>
        	<td width="75%" align="left">
        			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
        				  <input type="text" name="Descr" size="40" maxlength="200">
              </font>
        	</td>
        </tr>
        
        <tr bordercolor="#000099" height="50"> 
        	<td width="25%"> 
        		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
        				  <b>Login Gerente: </b>
              </font>
        	</td>
        	<td width="75%" align="left">
        			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
        				  <input type="text" name="Login" size="40" maxlength="40">
              </font>
        	</td>
        </tr>
        
        <tr bordercolor="#000099" height="50"> 
        	<td width="25%"> 
        		  <font face="Arial, Helvetica, sans-serif" size="2" color="#000099">
        				  <b>Nome Gerente: </b>
              </font>
        	</td>
        	<td width="75%" align="left">
        			<font face="Arial, Helvetica, sans-serif" color="#000000" size="2">
        				  <input type="text" name="NomeGeren" size="40" maxlength="60">
              </font>
        	</td>
        </tr>
        
    </table>
    
    <br>
    <button type="submit" class="btn btn-success" data-dismiss="modal">Cadastrar</button>

    </div>

</form>

</div>
</body>
</html>

<%   
  else
      Response.redirect("bemvindo.asp")
      
  end if
%>