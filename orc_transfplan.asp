<%@ Language=VBScript %>

<!--#include file="include/DBConnect.inc"-->

<HTML>
<HEAD>
<META NAME="GENERATOR" Content="Microsoft Visual Studio 6.0">

<title>Planilha de orçamento</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">
<script src="bootstrap/js/popper.min.js"></script>
<script src="bootstrap/js/bootstrap.min.js"></script>

<!--
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
-->

<script src="jquery/jquery.js"></script>


<% 
 
 SQL = "select codorcamento, Left(descricao,80) as descricao, CodLicitacao from orcamento where codun="&session("codun") & "order by codorcamento desc"
 Set Rs = CONN.Execute(SQL) 

 SQL = "select distinct un.nome from unidadenegocio un, usuario u where un.codun = u.codun and u.codgrupousuario > 1 order by un.nome"
 Set RsUnid = CONN.Execute(SQL) 
 
 SQL = "select un.nome as nomeunid, u.nome as nomeuser, matricula  from unidadenegocio un, usuario u where un.codun = u.codun and u.codgrupousuario > 1 order by un.nome, u.nome"
 Set RsUnidUser = CONN.Execute(SQL) 
 
%>

<script>
function uniduser(unid){
	var x=document.getElementsByName("usuario");
	
	while(x[0].length>0)
	{
		x[0].remove(0);
	}

	
	switch (unid){
		
		<%
		unidade = ""

		Do while not RsUnidUser.EOF
			if RsUnidUser("nomeunid") <> unidade then
				if unidade <> "" then
					response.Write("break;")
				end if
				
				unidade = RsUnidUser("nomeunid")
				response.Write("case '"& unidade &"' : ")
			end if
			
			response.Write("var z = document.createElement('option');")
			response.Write("z.value='"& RsUnidUser("matricula") &"';")
			response.Write("z.text='"& UCase(Replace(RsUnidUser("nomeuser"),"'","")) &"';")

			response.Write("x[0].add(z);")
			
		RsUnidUser.MoveNext
		loop
		%>
	}

}

function licita(campo){
  if (campo.options[campo.selectedIndex].licita > 0){
    document.getElementById("trans").disabled = true;
    document.getElementById("copy").checked = true;
    form1.submit1.value = "      Copiar      ";
  }
  else
  {
    document.getElementById("trans").disabled = false;
  }
}
</script>

</HEAD>

<BODY>

    <%Session("menu") = "Plan"%>
    <!--#include file="_menu.asp"-->
    
                      <!--Julio - 03/10/06----------------------------------
                    	 BLOQUEIO ACESSO NÃO AUTORIZADO-->
                      <%
                      CodOrcamento = request("codorcamento")
                      
                      if CodOrcamento = "" then
                    	 CodOrcamentoTemp = 0
                      else
                    	 CodOrcamentoTemp = CodOrcamento
                      end if
                    
                      %>
                    
                      <!--#include file="include/bloqueio.asp"-->
                    
                      <!---------------------------------------------------->
    
    <div style="background-color:#fff;width: 70%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Planilha para Orçamento
        </div>
        
        
        <div style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
        
              <form action="orc_transfplan_exec.asp" name="form1" action="post">

                  <input type="hidden" name="codorcamento" value="<%=request("codorcamento")%>">
                
                  <table width="100%"><tr><td align="center" valign="middle" style="background-color:#396da0; color: #fff;height: 35px;">
                  	 Transferência/Cópia de planilha para outra Unidade
                  </td></tr></table>
                  
                  <table width="100%" border="1">
                      <tr height="100px">
                          <td width="15%">
                  	          &nbsp;&nbsp;<b>Planilha Base:</b>
                          </td>
                          <td width="85%">
                               <%set rsDescrOrc = conn.Execute("select descricao from Orcamento where codorcamento=" & request("codorcamento"))%> 
                  	           <%=request("codorcamento") &" - "& rsDescrOrc("descricao")%>
                          </td>
                      </tr>
                  </table>

                
                  <table width="100%" border="1">
                      <tr>
                      		<td colspan="2">
                      		    &nbsp;    
                      		</td>
                    	</tr>
                    	<tr height="50px">
                      		<td width="15%">
                              &nbsp;&nbsp;<b>Unidade :</b>
                          </td>	
                      		<td width="85%">
                        			<SELECT name="unidade" style="font-size:12px" onChange="javascript:uniduser(this.value)"> 
                        				<%Do while not RsUnid.EOF%>
                        					<OPTION value="<%=RsUnid("nome")%>"><%=RsUnid("nome")%></OPTION>
                        				<%RsUnid.MoveNext%>
                        				<%loop%>
                        			</SELECT>
                      		</td>
                    	</tr>
                    		
                    	<tr height="50px">
                      		<td width="15%">
                              &nbsp;&nbsp;<b>Usuário :</b>
                          </td>	
                      		<td width="85%">
                        			<SELECT name="usuario" style="font-size:12px"> 
                        			   <option></option>
                        			</SELECT>
                        			<script>
                        				 uniduser(form1.unidade.value);
                        			</script>
                      		</td>
                    	</tr>
                    		
                    	<tr height="50px">	
                      		<td width="15%">
                              &nbsp;&nbsp;<b>Opção :</b>
                          </td>
                      		<td width="85%">
                        		   <table width="100%">
                                  <tr>	
                        		          <td width="20%">
                        		              <input type="radio" id="trans" name="transcopy" value="trans"  checked onClick="javascript:form1.submit1.value='   Transferir   '">&nbsp;Transferência
                                      </td> 
                                      <td width="50%">
                                          <input type="radio" id="copy" name="transcopy" value="copy" onClick="javascript:form1.submit1.value='      Copiar      '">&nbsp;Cópia
                                      </td>
                                      <td width="15%">
                                          <INPUT id="submit1" type="submit" value="   Transferir   " name="submit1" class="btn btn-success btn-sm">
                                      </td>
                                      <td width="15%">
                                          <input type="button" value="  Cancelar  " name="cancelar" class="btn btn-warning btn-sm" onClick="javascript:window.location.replace('orc_principal.asp')">
                                      </td>
                                  </tr>
                        		   </table> 
                      		</td>
                    	</tr>
                  </table>
                  
                  <script>
                      //if (document.codorcamento.options[document.codorcamento.selectedIndex].licita > 0){
                      //    document.getElementById("trans").disabled = true;
                      //    document.getElementById("copy").checked = true;
                      //    form1.submit1.value = "      Copiar      ";
                      //}
                  </script>
              </form>
        </div>
        
    </div>



<%conn.Close%>

</BODY>
</HTML>
