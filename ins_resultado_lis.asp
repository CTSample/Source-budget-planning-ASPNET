<!--#include file="include/DBConnect.inc"-->

<%
Caminho = "e:\Sistemas\spo\img\insumos"
%>

<html>
<head>
<title>Pesquisa de Insumos</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>


<script>
function findPosX(obj)
{
	var curleft = 0;
	if(obj.offsetParent)
		while(1)
		{
			curleft += obj.offsetLeft;
			if(!obj.offsetParent)
				break;
			obj = obj.offsetParent;
		}
	else if(obj.x)
		curleft += obj.x;
  
  PosX = curleft;
	return curleft;
}

function findPosY(obj)
{
	var curtop = 0;
	if(obj.offsetParent)
		while(1)
		{
			curtop += obj.offsetTop;
			if(!obj.offsetParent)
				break;
			obj = obj.offsetParent;
		}
	else if(obj.y)
		curtop += obj.y;

  PosY = curtop;
	return curtop;
}
function erroImg(){
  PosicionarImg(false, null,null);
}


function PosicionarImg(visivel, campo, arquivo){  
      var conteudo = document.getElementById("imgs");

      if (visivel){
        
        //var insumo = document.getElementById('tabinsumos').rows[campo.parentNode.rowIndex].cells[0].innerHTML.substring(0, 5) + ".jpg";
        var descrinsumo = document.getElementById('tabinsumos').rows[campo.parentNode.rowIndex].cells[2].innerHTML;
        var html = "";
         
        conteudo.style.left = findPosX(campo)+120;
        conteudo.style.top = findPosY(campo);
        conteudo.style.display = "block";
                                             
        html = "<table bgcolor='#FDE7C6' width='620'><tr><td><b>" + descrinsumo + "</b></td></tr>"; 
        html = html + "<tr bgcolor='#FFFFFF'><td align='center'><img src='img/insumos/"+ arquivo +"' onerror='javascript:erroImg();'></td></tr>";
        html = html + "</table>"
        
        conteudo.innerHTML = html;

      }
      else{
      
        conteudo.style.display = "none";
        
      }
}
</script>


</head>

<body>

    <% 
     'SQL = "EXECUTE pesMaxPreco" 
		 SQL = "EXECUTE pesMaxPrecoHana" 
		 Set RSAnoMes = Conn.Execute(sql) 	
		 If Not RSAnoMes.EOF Then 
			 MesAno = Right(RSAnoMes("AnoMes"),2) & "/" & Left(RSAnoMes("AnoMes"),4) 
			 AnoMes = RSAnoMes("AnoMes") 
		 Else 
			 MesAno = "__/____" 
			 AnoMes = "000000" 
		 End If 
		 RSAnoMes.Close 
     %>



    <%Session("menu") = "Insu"%>
    <!--#include file="_menu.asp"-->
    
    <div style="background-color:#fff;width: 95%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;box-shadow: 5px 5px 5px #999;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Pesquisa de Insumos
        </div>
        
        <div>
          &nbsp;&nbsp;&nbsp;<b>Mês/Ano atual: <% =MesAno %></b> 
          &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <b>Obs:</b> Grandezas após asteriscos ( * ) indicam a aceitação de valores aproximados.
        </div>
        
        <div style="width: 98.8%;" align="center">
              <table border="1" class="table table-bordered table-hover">
      		        <thead>
                      <tr style="background-color:#396da0;color: white;font-weight: 600"> 
                          <td align="center" width="8%"> 
                              Código
                          </td>
                          <td align="left" width="70%"> 
                              Descrição 
                          </td>
                          <td align="center" width="8%">
                              Unid. Med.
                          </td>
                          <td align="center" width="14%">
                              Preço
                          </td>
                      </tr>
                  <thead>
              </table>
        </div>
        
        <div class="overflow-scroll" style="width: 100%;height: 78%;" align="center">
		
              <table border="1" class="table table-bordered table-hover">
                  
                  <tbody>
      
                        <%  '24/11/10 - Julio - Acrescentei "imprimir <> 0"   '-----------------------------------------%>
                        <% 
                           if Session("codUsuario") = "" then
                              sql = "EXECUTE lisInsumos2 '"& Caminho &"','',''" 
                           else
                              sql = "EXECUTE lisInsumos2 '" & Caminho & "'," & Session("codUsuario") & "," & Session("codGrupoUsuario") 
                           end if
                        '--------------------------------------------------------------------------------------------------
                        
                    		If Trim(Request("codigo")) = "" Then
                          sql = sql + ",''"
                        else
                    			sql = sql + ",'"& Trim(Request("codigo")) &"'"
                    		end if
                    		
                    		If Trim(Request("nome")) = "" Then
                          sql = sql + ",''"
                        else
                    			sql = sql + ",'" & Trim(Request("nome")) & "'"
                    		end if
                    		
                    		If Trim(Request("filtro")) = "" Then
                          sql = sql + ",''"
                        else
                    			sql = sql + ",'" & Trim(Request("filtro")) & "'"
                    		end if
                    	
                    
                    		 	on error resume next

                          Set RSInsumos = Conn.Execute(sql) 
                          
                          If Err.Number <> 0 Then
                             Response.write(Err.Number)
                             response.write("<br>")
                             response.write(Err.description)
                             response.write("<br>")
                             response.write(query)
                             response.write("<br><br>")
                             response.end
                          end if
                          
                          on error goto 0
                    				     
                    		 If Not RSInsumos.EOF Then 
                    		
                    			Do While Not RSInsumos.EOF
                    		%>
                    		    
                    	      <tr onmouseout="javascript:PosicionarImg(false,this,null);" valign="top" <%if RSInsumos("imprimir") = 0 then%>bgcolor="#EDE0DE"<%else%>bgcolor="#FFFFFF"<%end if%> bordercolor="#000099">
                             
                               <td align="center" width="8%" >
                      				      <a href="ins_precoano_lis2.asp?Codinsumo=<%=RSInsumos("Codinsumo") & "&AnoMes=" & AnoMes %>"   ><% =RSInsumos("codigo") %></a>
                      			   </td>
                          
                               <td align="left" width="70%">
                    				        <% =RSInsumos("nome") %> 
                               </td>
                               
                               <td align="center" width="8%">
                        				    <% =RSInsumos("UnidadeMedida") %>
                               </td>
                                
                               <td align="center" width="14%">
                    				        <% If RSInsumos("PrecoUnitario") <> "" Then %>
                    					           <% =ConverteValor(RSInsumos("PrecoUnitario"),2) %>
                    				        <% Else %>
                    					           0,00
                    				        <% End If%>
                               </td>
                                
                            </tr>
                    
                    		<% 		
                    			RSInsumos.MoveNext
                    			Loop
                    			RSInsumos.Close()
                    			
                    			Else
                    		%>      
                    	      <tr valign="top" bgcolor="#FFFFFF" bordercolor="#000099"> 
                                <td height="20" COLSPAN="5">
                    				        Não existem insumos com os critérios pesquisados! 
                    		        </td>
                    		    </tr>
                    		 <% End If %>
                              
                  </tbody>
              </table>
              
             

        </div>
        
    </div>

		
		
		
</body>
</html>

<%
Conn.close 
%>

<!--#include file="include/ConverteValor.inc"-->


<div id="imgs" style="position:absolute;border-style:solid;border-width:medium;border-color:#FDE7C6">
</div>

<script>
  var imgs = document.getElementById("imgs");
  imgs.style.display = "none";
</script> 