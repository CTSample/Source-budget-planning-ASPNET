<%@ Language=VBScript %>
<!--#include file="include/DBConnect.inc"-->
<!--#include file="include/ASPTimeOut.inc" -->
<%
server.ScriptTimeout = 400000
'response.Buffer = False


TempoSQL = Conn.commandtimeout
Conn.commandtimeout = 100000

'Atualizado em 19/10/2007 - Julio
'- Serviços que não constam no i0 nem nos serviços especiais
'- Serviços duplicados 

'Atualizado em 31/03/2017 - Julio
'Frentes/Grupos/Subgrupos vazios
'Grupo de mercadorias vazio

'29/04/2020 - Julio
'Verifica se existem caracteres especiais.
%>

<HTML>
<HEAD>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">


<script>
	function excluir(orc,frente,codservico,codun)
		{
		if (confirm ("Deseja realmente excluir o serviço?"))
			//window.location = "plan_servico_sql.asp?CodOrcamento="+ orc +"&CodFrente="+ frente +"&CodServico="+ codservico +"&CodUN="+ codun +"&Tipo=E&Origem=Depura";
			window.location = "Ajax/plan_servico_sqlX.asp?CodOrcamento="+ orc +"&CodFrente="+ frente +"&CodServico="+ codservico +"&CodUN="+ codun +"&Tipo=E&Origem=Depura";
		}
    
  function excluir_se(orc)
		{
		if (confirm ("Deseja realmente excluir TODOS os serviços especiais listados?"))
			window.location = "plan_se_exclui_sql.asp?CodOrcamento="+ orc;
		}
		
	function ApareceDivErro(visivel){  
  var conteudo = document.getElementById("divNErros");
    if (visivel){
      conteudo.style.display = "block";
    }
    else{
      conteudo.style.display = "none";
    }
  }
</script>

</HEAD>

<BODY style="margin-top: 155px">


<!--BLOQUEIO ACESSO NÃO AUTORIZADO------------------->
<%

set RsBloqueio=conn.Execute("SELECT codun, codadmin FROM orcamento WHERE (CodOrcamento = "& request("codorcamento") &") and ((codun = "& Session("CodUN") &") or (codadmin = "& Session("CodUN") &") or (codunlicit = "& Session("CodUN") &"))")
	
if (RsBloqueio.eof and RsBloqueio.bof) then
    Response.redirect("bloqueio_Planilha_Negado.asp")
    Response.End 
end if  
 
%>
<!---------------------------------------------------->

    <div class="fixed-top" align="center" style="border-radius:10px;">
        <table border="1" width="100%">
            <tr style="background-color:#396da0;"><td align="center">
                  <table border="0" cellpadding="4" cellspacing="0" width="95%">
                      <tr style="background-color:#396da0; font-size:19px; color: #fff;">
                          <td>
                              <b><i>Depura&ccedil&atildeo</b></i>
                          </td>
                      </tr>
                      
                      <tr style="background-color:#396da0; font-size:14px; color: #fff;">
                          <td>
                              <div id="divNErros">
                                  <b>Os itens abaixo apresentam erros e precisam ser corrigidos antes do cadastro da contratação!</b>
                              </div>
                              <hr>
                              <script>ApareceDivErro(false);</script>
                          </td>
                      </tr>
                      
                      <tr style="background-color:#396da0; font-size:14px; color: #fff;" valign="top">
                          <td>
                              <%set rs=conn.Execute("select descricao from orcamento where codorcamento='"&request("codorcamento")&"'")%>
                              <b><i>
                                  OBJETO: <%=rs("descricao")%>
                                  <hr>    
                              </b></i>
                          </td>
                      </tr>
                      
                  </table>  
            </td></tr>
        </table>
    </div>
    
<br>

<font face="verdana" size="2">

<%rs.close%>


<!--Verificação do cadastro de licitações-->
<%'if request("origem") = "licit" then
	DepuraOK = True
'end if%>

<!------------------------------------------------------------------------------------------------------------------->

<table width="100%" border="0" bordercolor="#330099" cellspacing="1" bgcolor="#ffffff">

<%if request("Erro") <> 1 then%>

    <%set rsvazia=conn.Execute("select * from frenteservico where codorcamento = "& request("codorcamento"))
		if rsvazia.bof and rsvazia.eof then%>
		  <tr>
		    <td><font color="#FF0000">A planilha não possui serviços cadastrados!</font></td>
		    <%DepuraOK = False%>
		  </tr>
		<%end if%>
		<%rsvazia.close%>

		<%set rsgb=conn.Execute("gbnotone " & request("codorcamento"))%>
		<%if rsgb.bof and rsgb.eof then%>
    
        <!--
		    <tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
		    -->
    <%else
			DepuraOK = False
      
      %>
      
      <tr>
        	<td bgcolor="#AA0000" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Itens com unidade 'GB' e quant. diferente de 1:</b></td>
    	</tr>
      
      
      <tr><td>
        <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
          <tr bgcolor="#eeeeee">
        		<td align="center" width="10%"><font size="1">ITEM</font></td>
        		<td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
        		<td align="center"><font size="1" width="30%">DESCRIÇÃO</font></td>
        		<td align="center"  width="15%"><font size="1">QUANTIDADE</font></td>
            <td width="25%">&nbsp;</td>
    		  </tr>
              <%
          		do while not rsgb.eof%>
          			<%if len(rsgb("codfrente"))="7" then
          				codfrentetela= "0" & rsgb("codfrente")
          			else
          				codfrentetela=rsgb("codfrente")
          			end if%>
          		<tr bgcolor="#ffffff">
          		<td align="center"><font size="1"><%=codfrentetela%></font></td>
          		<td align="center"><font size="1"><%=rsgb("codservico")%></font></td>
          		<td align="left"><font size="1"><%=rsgb("nome")%></font></td>
          		<td align="center"><font size="1"><%=FormatNumber(rsgb("coeficiente"),2)%></font></td>
              <td>&nbsp;</td>
          		</tr>
          		<%rsgb.movenext%>
          		<%loop%>
              
        </table>
      </td></tr>
      
      <tr><td>&nbsp;</td></tr>
              
    <%end if%>
    <%rsgb.close%>
  
<!------------------------------------------------------------------------------------------------------------------->  
  
		<%set rszr=conn.Execute("preczeroHana "& request("codorcamento"))
		if rszr.bof and rszr.eof then%>
    
      <!--
			<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
      -->
      
		<%else
				DepuraOK = False
        
        %>
        <tr>
      	   <td bgcolor="#AA0000" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Pre&ccedilos Especiais zerados:</b></td>
      	</tr>
        
        <tr><td>
            <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
              <tr bgcolor="#eeeeee">
            		<td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
            		<td align="center" width="90%"><font size="1">DESCRIÇÃO</font></td>
        		  </tr>
            
              <%
            
        			do while not rszr.eof%>
          			<tr bgcolor="#ffffff">
          			<td align="center"><font size="1"><%=rszr("codservicoespecial")%></font></td>
          			<td><font size="1"><%=rszr("descr")%></font></td>
          			</tr>
        			<%rszr.movenext%>
        			<%loop%>
            </table>
        </td></tr>
        
      <tr><td>&nbsp;</td></tr>
          
    <%end if%>
    <%rszr.close%>
    
   
<!-------------------------------------------------------------------------------------------------------------------> 


<!------------------------------------------------------------------------------------------------------------------->  
      
		<%set rsEspDupl=conn.Execute("select CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservico, s.DescrCompleta from PrecoServicoEspecial p inner join banco.dbo.servicos s ON p.codservico=s.codservico WHERE (p.CodOrcamento = "& request("codorcamento") &" and s.status=2) group by s.codservico, s.Tipo_BE, s.DescrCompleta having count(s.codservico) > 1")
		if rsEspDupl.bof and rsEspDupl.eof then%>
    
      <!--
			<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
      -->
      
		<%else
				DepuraOK = False
        
        %>
        <tr>
      	   <td bgcolor="#AA0000" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Serviços Especiais duplicados:</b></td>
      	</tr>
        
        <tr><td>
            <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
              <tr bgcolor="#eeeeee">
            		<td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
            		<td align="center" width="90%"><font size="1">DESCRIÇÃO</font></td>
        		  </tr>
            
              <%
            
        			do while not rsEspDupl.eof%>
          			<tr bgcolor="#ffffff">
          			<td align="center"><font size="1"><%=rsEspDupl("codservico")%></font></td>
          			<td><font size="1"><%=rsEspDupl("DescrCompleta")%></font></td>
          			</tr>
        			<%rsEspDupl.movenext%>
        			<%loop%>
            </table>
        </td></tr>
        
      <tr><td>&nbsp;</td></tr>
          
    <%end if%>
    <%rsEspDupl.close%>
    
   
<!------------------------------------------------------------------------------------------------------------------->
 

		<%  sql = "select CodFrente, NomeFrente from ("
        sql = sql & " select O.CodFrente, O.NomeFrente from OrcamentoFrente O LEFT JOIN FrenteServico F ON left(O.CodFrente,LEN(O.CodFrente)-2) = left(F.CodFrente,LEN(F.CodFrente)-2) and O.CodOrcamento=F.CodOrcamento where F.CodFrente is Null and not O.CodFrente like '%0000' and O.CodOrcamento="& request("codorcamento")
        sql = sql & " UNION"
        sql = sql & " select O.CodFrente, O.NomeFrente from OrcamentoFrente O LEFT JOIN FrenteServico F ON left(O.CodFrente,LEN(O.CodFrente)-4) = left(F.CodFrente,LEN(F.CodFrente)-4) and O.CodOrcamento=F.CodOrcamento where F.CodFrente is Null and not O.CodFrente like '%000000' and O.CodOrcamento="& request("codorcamento")
        sql = sql & " UNION"
        sql = sql & " select O.CodFrente, O.NomeFrente from OrcamentoFrente O LEFT JOIN FrenteServico F ON left(O.CodFrente,LEN(O.CodFrente)-6) = left(F.CodFrente,LEN(F.CodFrente)-6) and O.CodOrcamento=F.CodOrcamento where F.CodFrente is Null and O.CodOrcamento="& request("codorcamento")
        sql = sql & " ) GSG order by CodFrente"
        
        set rssubvazio=conn.Execute(sql)
    
		if rssubvazio.bof and rssubvazio.eof then%>
		<%else
				DepuraOK = False
        
        %>
        <tr>
      	   <td bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Frentes/Grupos/Subgrupos vazios:</b></td>
      	</tr>
        
        <tr><td>
            <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
              <tr bgcolor="#eeeeee">
            		<td align="center" width="10%"><font size="1">ITEM</font></td>
            		<td align="center" width="90%"><font size="1">ESPECIFICAÇÃO</font></td>
        		  </tr>
            
              <%
            
        			do while not rssubvazio.eof%>
          			<tr bgcolor="#ffffff">
          			    <td align="center">
                        <font size="1">
                        <%if len(rssubvazio("codfrente"))="7" then response.write("0" & rssubvazio("codfrente")) else response.write(rssubvazio("codfrente")) end if%>
                        </font>
                    </td>
                    <td align="left">
                        <font size="1">
                        <%=rssubvazio("nomefrente")%>
                        </font>
                    </td>
          			</tr>
        			<%rssubvazio.movenext%>
        			<%loop%>
            </table>
        </td></tr>
        
      <tr><td>&nbsp;</td></tr>
          
    <%end if%>
    <%rssubvazio.close%>
    
<!------------------------------------------------------------------------------------------------------------------->
  
		<%
        'set rsServGrupo=conn.Execute("SELECT (CodFrente+counter) as Item, codservico FROM FrenteServico WHERE CodOrcamento=" & request("codorcamento") & " and CodFrente like '%000000'")
        set rsServGrupo=conn.Execute("SELECT (CodFrente+counter) as Item, codservico FROM FrenteServico WHERE CodOrcamento=" & request("codorcamento") & " and CodFrente like '%0000'")
		if rsServGrupo.bof and rsServGrupo.eof then%>
    
      <!--
			<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
      -->
      
		<%else
				DepuraOK = False
        
        %>
        <tr>
      	   <td bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Serviços que não estão em subgrupos:</b></td>
      	</tr>
        
        <tr><td>
            <table width="25%" border="1" bordercolor="#330099" CELLSPACING=0>
              <tr bgcolor="#eeeeee">
                <td align="center" width="100%"><font size="1">ITEM</font></td>
                <!------
                <td align="center" width="45%"><font size="1">Nº PREÇO</font></td>
                ------->
        	  </tr>
        		
            <%  
            if len(rsServGrupo("Item"))="10" then
               itemtela="00" & rsServGrupo("Item")
            elseif len(rsServGrupo("Item"))="11" then
               itemtela="0" & rsServGrupo("Item")
            else
               itemtela=rsServGrupo("Item")
            end if
            
            
        			do while not rsServGrupo.eof%>
            			<tr bgcolor="#ffffff">
                			<td align="center"><font size="1"><%=itemtela%></font></td>
                            <!------------
                			<td align="center"><font size="1"><%=rsServGrupo("codservico")%></font></td>
                            ------------->
            			</tr>
        			<%rsServGrupo.movenext%>
        			<%loop%>
            </table>
        </td></tr>
        
      <tr><td>&nbsp;</td></tr>
          
    <%end if%>
    <%rsServGrupo.close%>
    

<!------------------------------------------------------------------------------------------------------------------->


<% '29/04/2020 - Julio - Verifica se existem caracteres especiais.
    sql = "select '2' as Tipo, CodFrente, NomeFrente from OrcamentoFrente where" 
    sql = sql & " (NomeFrente like '%'+ CHAR(1) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(2) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(3) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(4) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(5) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(6) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(7) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(8) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(9) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(10) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(11) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(12) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(13) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(14) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(15) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(16) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(17) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(18) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(19) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(20) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(21) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(22) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(23) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(24) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(25) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(26) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(27) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(28) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(29) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(30) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(31) +'%' or"
    sql = sql & " NomeFrente like '%'+ CHAR(127) +'%' or"
    sql = sql & " NomeFrente like '%@%' or"
    sql = sql & " NomeFrente like '%&%;%')"
    sql = sql & " and CodOrcamento="& request("codorcamento")
    
    sql = sql & " UNION"
    
    sql = sql & " select '3' as Tipo, CodServicoEspecial, Nome from ServicoEspecial where" 
    sql = sql & " (Nome like '%'+ CHAR(1) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(2) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(3) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(4) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(5) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(6) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(7) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(8) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(9) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(10) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(11) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(12) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(13) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(14) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(15) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(16) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(17) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(18) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(19) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(20) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(21) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(22) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(23) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(24) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(25) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(26) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(27) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(28) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(29) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(30) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(31) +'%' or"
    sql = sql & " Nome like '%'+ CHAR(127) +'%' or"
    sql = sql & " Nome like '%@%' or"
    sql = sql & " Nome like '%&%;%')"
    sql = sql & " and CodOrcamento="& request("codorcamento") 
    
    sql = sql & " UNION"
    
    sql = sql & " select '1' as Tipo, Null as NaoUsa, Descricao from Orcamento where"
    sql = sql & " (Descricao like '%'+ CHAR(1) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(2) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(3) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(4) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(5) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(6) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(7) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(8) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(9) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(10) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(11) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(12) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(13) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(14) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(15) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(16) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(17) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(18) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(19) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(20) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(21) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(22) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(23) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(24) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(25) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(26) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(27) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(28) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(29) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(30) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(31) +'%' or"
    sql = sql & " Descricao like '%'+ CHAR(127) +'%' or"
    sql = sql & " Descricao like '%@%' or"
    sql = sql & " Descricao like '%&%;%')"
    sql = sql & " and CodOrcamento="& request("codorcamento")
    
    sql = sql & " order by Tipo, codfrente"

    set rs_ce=conn.Execute(sql)
    
		if rs_ce.bof and rs_ce.eof then%>
		<%else
				DepuraOK = False
        
        %>
        <tr>
      	   <td bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Caracteres Especiais que devem ser removidos (Envie e-mail ao TEV com um print desta tela):</b></td>
      	</tr>
        
        <tr><td>
            <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
              <tr bgcolor="#eeeeee">
            		<td align="center" width="10%"><font size="1">ITEM/Nº PREÇO</font></td>
            		<td align="center" width="15%"><font size="1">TIPO</font></td>
            		<td align="center" width="75%"><font size="1">ESPECIFICAÇÃO</font></td>
        		  </tr>
            
              <%
            
        			do while not rs_ce.eof%>
          			<tr bgcolor="#ffffff">
          			    <td align="center">
                        <font size="1">
                        <%  
                            if rs_ce("Tipo") = "1" then
                            %>&nbsp;<%    
                            else
                                if len(rs_ce("codfrente"))="7" then response.write("0" & rs_ce("codfrente")) else response.write(rs_ce("codfrente")) end if
                            end if%>
                        </font>
                    </td>
                    <td align="left">
                        <font size="1">
                        <%if rs_ce("Tipo") = "1" then%>
                            Objeto
                        <%elseif rs_ce("Tipo") = "2" then%>
                            Frente/Grupo/SubGrupo
                        <%else%>
                            Serviço Especial
                        <%end if%>
                        </font>
                    </td>
                    <td align="left">
                        <font size="1">
                        <%=rs_ce("nomefrente")%>
                        </font>
                    </td>
          			</tr>
        			<%rs_ce.movenext%>
        			<%loop%>
            </table>
        </td></tr>
        
      <tr><td>&nbsp;</td></tr>
          
    <%end if%>
    <%rs_ce.close%>


    
<!-------------------------------------------------------------------------------------------------------------------> 
        
		<%
		set rsqtd=conn.Execute("qtdzeroHana "& request("codorcamento"))
			if rsqtd.bof and rsqtd.eof then			
		%>
      
      <!--
			<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
      -->
      
			<%else
				DepuraOK = False
        
        %>
        
        <tr>
      	   <td bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Itens com quant. igual a zero:</b></td>
      	</tr>
        
        <tr><td>
            <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
              <tr bgcolor="#eeeeee">
                <td align="center" width="10%"><font size="1">ITEM</font></td>
            		<td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
            		<td align="center" width="80%"><font size="1">DESCRIÇÃO</font></td>
        		  </tr>
        
        <%
        
        			do while not rsqtd.eof%>
        			<%
        				if len(rsqtd("codfrente"))="7" then
        				codfrentetela="0" & rsqtd("codfrente")
        				else
        				codfrentetela=rsqtd("codfrente")
        				end if
        				%>
        			<tr bgcolor="#ffffff">
            			<td align="center"><font size="1"><%=codfrentetela%></font></td>
            			<td align="center"><font size="1"><%=rsqtd("codservico")%></font></td>
            			<td><font size="1"><%=rsqtd("nome")%></font></td>
        			</tr>
        			<%rsqtd.movenext%>
        			<%loop%>
          
            </table>
        </td></tr>
        
      <tr><td>&nbsp;</td></tr>
        
		<%end if%>
		<%rsqtd.close%>
    
<!------------------------------------------------------------------------------------------------------------------->    
    
	<%'set graucomplexidade=server.CreateObject("adodb.recordset")%>
	<%set graucomplexidade=conn.Execute("select codniveldificuldade from orcamento where codorcamento="&request("codorcamento"))%>
    <%if graucomplexidade("codniveldificuldade")<>" " then%>
    
    		<%
    		set rsgrcomplx=conn.Execute("graucomplexidadeHana "&request("codorcamento")&","&graucomplexidade("codniveldificuldade"))
    		if rsgrcomplx.bof and rsgrcomplx.eof then
    		%>
        
        <!--
    		<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
        -->
        
    		<%else
    			DepuraOK = False
          
          %>
          
          <tr>
        	   <td colspan="4" bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Grau de complexidade - grau de complexidade da planilha(<%=graucomplexidade("codniveldificuldade")%>):</b></td>
        	</tr>
          
          <tr><td>
            <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
              <tr bgcolor="#eeeeee">
                <td align="center" width="10%"><font size="1">ITEM</font></td>
            		<td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
            		<td align="center" width="70%"><font size="1">DESCRIÇÃO</font></td>
                <td align="center" width="10%"><font size="1">NÍVEL</font></td>
        		  </tr>
          
              <%
              
        			do while not rsgrcomplx.eof
        				if len(rsgrcomplx("codfrente"))=7 then
        					codfrentetela="0"&rsgrcomplx("codfrente")
        				else
        					codfrentetela=rsgrcomplx("codfrente")
        				end if
        			%>
        			<tr bgcolor="#ffffff">
          			<td align="center"><font size="1"><%=codfrentetela%></font></td>
          			<td align="center"><font size="1"><%=rsgrcomplx("codservico")%></font></td>
          			<td><font size="1"><%=rsgrcomplx("nome")%></font></td>
          			<td align="center"><font size="1"><%=rsgrcomplx("codniveldificuldade")%></font></td>
        			</tr>
        			<%rsgrcomplx.movenext%>
        			<%loop%>
              
            </table>
        </td></tr>
        
      <tr><td>&nbsp;</td></tr>
              
    		<%end if%>
    <%end if%>

<%end if%>

<!---------------------------------------------------------------------------------------------------------------->
    <form name="fdepura" method="post" action="plan_excluirservs.asp">
          <input type="hidden" name="codorcamento" value="<%=request("codorcamento")%>">
          
          <!--USADA NA PAG DE EXCLUSÃO-->
          <input type="hidden" name="praOnde" value="Depura">
          
      		<%
          
          '23/11/2010 - Julio - Acrescentei os serviços que estiverem no i0 mas não são publicados
      		'set rssnc=conn.Execute("select fs.codfrente+fs.counter as codfrente, s.codservicoSiiS, s.codservico, fs.coeficiente  from frenteservico fs, servico s where (s.codservico=fs.codservico) and (codorcamento = "& request("codorcamento") &") and ((s.codservico not in (select codservico from precoservico where anomes = (select datai0 from orcamento where (codorcamento = "& request("codorcamento") &"))))  OR (s.codservico in (select codservico from precoservico where imprimir=0 and anomes = (select datai0 from orcamento where (codorcamento = "& request("codorcamento") &"))))) and (s.codservico not in (select codservicoespecial from servicoespecial where codorcamento = "& request("codorcamento") &"))")
      		 set rssnc=conn.Execute("select fs.codfrente+fs.counter as codfrente, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as codservicoSiiS, s.codservico, fs.coeficiente from frenteservico fs, banco.dbo.servicos s where (s.codservico=fs.CodServicoNovo) and (codorcamento = "& request("codorcamento") &") and ((s.codservico not in (select codservico from banco.dbo.precoservico where anomes = (select datai0 from orcamento where (codorcamento = "& request("codorcamento") &")))) OR (s.codservico in (select codservico from banco.dbo.precoservico where imprimir=0 and anomes = (select datai0 from orcamento where (codorcamento = "& request("codorcamento") &"))))) and (s.codservico not in (select codservico from PrecoServicoEspecial where codorcamento = "& request("codorcamento") &"))")
            
          'set rssnc=conn.Execute("select * from frenteservico where (codorcamento = "& request("codorcamento") &") and  (codservico not in (select codservico from precoservico where anomes = (select datai0 from orcamento where (codorcamento = "& request("codorcamento") &")))) and (codservico not in (select codservicoespecial from servicoespecial where codorcamento = "& request("codorcamento") &"))")
                                                                                                                                                                                                                                                                                     
      		
      			if rssnc.bof and rssnc.eof then			
      		%>
              
              <!--
      				<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
              -->
              
      			<%else
      				DepuraOK = False
              
                    %>
                    
                            <tr>
                        		  <td colspan="4" bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Serviços sem valor neste i0 ou não constantes na tabela de serviços especiais:</b></td>
                        		</tr>
                        		
                                <!-------------------
                        		<tr>
                        		  <td colspan="4" bgcolor="#FDE7C6"><font size="1"><b>Selecione os serviços e pressione o botão "Excluir"</b></font> &nbsp;&nbsp;&nbsp;&nbsp; <input type="submit" value="Excluir"</td>
                        		</tr>
                                ---------------------->
                            
                            <tr><td>
                                <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
                                  <tr bgcolor="#eeeeee">
                                    <td align="center" width="5%"><font size="1">EXCLUIR</font></td>  
                                    <td align="center" width="10%"><font size="1">ITEM</font></td>
                                		<td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
                                		<td align="center" width="20%"><font size="1">QUANTIDADE</font></td>
                                    <td align="center" width="55%"><font size="1">&nbsp;</font></td>
                            		  </tr>
                            
                                  <%
                                  
                          				do while not rssnc.eof%>
                          					<%
                          						if len(rssnc("codfrente"))="7" then
                          							codfrentetela="0" & rssnc("codfrente")
                          						else
                          							codfrentetela=rssnc("codfrente")
                          						end if
                          						%>
                          
                          					<tr bgcolor="#ffffff">
                          					  <td align="center"> 
                          					     <input type="checkbox" name="cb<%=codfrentetela & "_" & rssnc("codservico")%>">
                                      </td> 
                            					<td align="center"><font size="1"><%=codfrentetela%></font></td>
                            					<td align="center"><font size="1"><%=rssnc("codservicoSiiS")%></font></td>
                            					<td align="center"><font size="1"><%=FormatNumber(rssnc("coeficiente"),2)%></font></td>
                                      <td>
                                      &nbsp;<!---------<a href="javascript:excluir(<%'=request("codorcamento")&","&rssnc("codfrente")&",'"&rssnc("codservico")&"',"&Session("codUN")%>)" title="Excluir" width="10"><font size="1">Excluir o serviço</font></a>&nbsp;----------->
                                      </td>
                          					</tr>
                          				<%rssnc.movenext%>
                          				<%loop%>
                                  
                                </table>
                            </td></tr>
                            
                          <tr><td>&nbsp;</td></tr> 
                  
                  
                    
      			<%end if%>
          
      		<%rssnc.close%>
    </form>
<!---------------------------------------------------------------->

<%if request("Erro") <> 1 then%>

		<% 
		set rsdupl=conn.Execute("SELECT (CodFrente+Counter) as Item, CONCAT(s.Tipo_BE,FORMAT(s.codservico, '00000000')) as CodServicoNovo, s.DescrCompleta as descr FROM FrenteServico inner join banco.dbo.Servicos s ON s.CodServico=FrenteServico.CodServicoNovo WHERE (((CodFrente) In (SELECT [CodFrente] FROM [FrenteServico] As Tmp GROUP BY [CodFrente],[CodOrcamento],[CodServicoNovo] HAVING Count(*)>1  And [CodOrcamento] = [FrenteServico].[CodOrcamento] And [CodServicoNovo] = [FrenteServico].[CodServicoNovo])) AND ((FrenteServico.CodOrcamento)="& request("codorcamento") &")) ORDER BY CodFrente, Counter, CodServicoNovo")
		
		if rsdupl.bof and rsdupl.eof then			
		%>
		
        <!--
    		<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
        -->
		
    <%else
				DepuraOK = False
        %>
        
        <tr>
      	   <td colspan="4" bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Serviços duplicados:</b></td>
		    </tr>
        
        <tr><td>
                <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
                   <tr bgcolor="#eeeeee">
                      <td align="center" width="10%"><font size="1">ITEM</font></td>
                      <td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
                      <td align="center" width="80%"><font size="1">DESCR.</font></td>
                   </tr>
        
                  <%
          				do while not rsdupl.eof%>
          					<%
          						if len(rsdupl("Item"))="7" then
          							codfrentetela="0" & rsdupl("Item")
          						else
          							codfrentetela=rsdupl("Item")
          						end if
          						%> 
          					<tr>
            					<td align="center"><font size="1"><%=codfrentetela%></font></td>
            					<td align="center"><font size="1"><%=rsdupl("CodServicoNovo")%></font></td>
                                <td><font size="1"><%=rsdupl("Descr")%></font></td>
          					</tr>
          				<%rsdupl.movenext%>
          				<%loop%>
                  
                </table>
        </td></tr>
                      
        <tr><td>&nbsp;</td></tr>
                  
			<%end if%>
      
		<%rsdupl.close%>

<%end if%>

<!---------------------------------------------------------------->

<!--JULIO - 09/08/10---------------------------------------------->
		<%
    'set rsitemiz=conn.Execute("select * from frenteservico where codorcamento = "& request("codorcamento") &" and codfrente not in (select codfrente from orcamentofrente where codorcamento = "& request("codorcamento") &")")
    set rsitemiz=conn.Execute("select F.CodFrente, F.CodServico from frenteservico F LEFT JOIN OrcamentoFrente O ON F.CodFrente=O.CodFrente and F.CodOrcamento=O.CodOrcamento where O.CodFrente is Null and F.codorcamento = "& request("codorcamento"))
		
			if rsitemiz.bof and rsitemiz.eof then			
		%>
    
        <!--
				<tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
        -->
        
			<%else
				DepuraOK = False
        %>
        
        <tr>
    		    <td colspan="4" bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><b>Itemização incorreta (Excluir e incluir o item novamente):</b></td>
    		</tr>
        
        <tr><td>
                <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
                   <tr bgcolor="#eeeeee">
                      <td align="center" width="10%"><font size="1">ITEM</font></td>
                      <td align="center" width="10%"><font size="1">Nº PREÇO</font></td>
                      <td align="center" width="80%"><font size="1">&nbsp;</font></td>
                   </tr>
        
                  <%
          				do while not rsitemiz.eof%>
          					<%
          						if len(rsitemiz("codfrente"))="7" then
          							codfrentetela="0" & rsitemiz("codfrente")
          						else
          							codfrentetela=rsitemiz("codfrente")
          						end if
          						%>
          					
          					<tr>
              					<td align="center"><font size="1"><%=codfrentetela%></font></td>
              					<td align="center"><font size="1"><%=left(rsitemiz("codservico"),6)%></font></td>
                        <td>&nbsp;<a href="javascript:excluir(<%=request("codorcamento")&","&rsitemiz("codfrente")&",'"&rsitemiz("codservico")&"',"&Session("codUN")%>)" title="Excluir" width="10"><font size="1">Excluir o serviço</font></a></td>
          					</tr>
          				<%rsitemiz.movenext%>
          				<%loop%>
                  
                </table>
        </td></tr>
                      
        <tr><td>&nbsp;</td></tr>
        
			<%end if%>
		<%rsitemiz.close%>
    
<!---------------------------------------------------------------->

<%  'PARA EXCLUIR OS SERVIÇOS LISTADOS UTILIZAR A PROCEDURE pesServEspecialIgualBancoEXCLUIR
set RSServEspecB = Conn.Execute("pesServEspecialIgualBanco "& Request("Codorcamento"))

    if RSServEspecB.BOF and RSServEspecB.EOF then
    %>

    <!--
		  <tr><td colspan="4"><font size="1">N&atildeo encontrado.</font></td></tr>
    -->
    
    <%else%>

          <tr>
              <td colspan="4" bgcolor="#396da0" style="font-size:15px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#FFFFFF"><B>ERRO NOS SERVIÇOS ESPECIAIS. INFORME OS SEGUINTES CODIGOS AO TEV</B></b></td>
          </tr>
      
          <tr>
              <td colspan="4"><font size="1"><a href="javascript:excluir_se(<%=request("codorcamento")%>)" title="Excluir" width="10">Excluir todos os serviços</a></font></td>
          </tr>
      
          <tr><td>
              <table width="100%" border="1" bordercolor="#330099" CELLSPACING=0>
                  <tr bgcolor="#FDE7C6">
                      <td width="10%" align="center"><font size="1">Núm. do Preço</font></td>
                      <td width="10%" align="center"><font size="1">Valor Serv. Especial</font></td>
                      <td width="10%" align="center"><font size="1">Valor Banco</font></td>
                      <td width="70%"><font size="1">&nbsp;</font></td>
                  </tr>
      
                  <%
                  depuraOK = False
                  Do While not RSServEspecB.EOF
                  %>
                    	<tr>
                          <td align="center"><font size="1"><%=RSServEspecB("CodServicoEspecial")%></font></td>
                          <td align="center"><font size="1"><%=formatnumber(RSServEspecB("precoservesp"),2)%></font></td>
                          <td align="center"><font size="1"><%=formatnumber(RSServEspecB("precobanco"),2)%></font></td>
                          <td>&nbsp;</td>
                      </tr>
                    <%RSServEspecB.MoveNext%>
                    <%loop%>
              
              </table>
          
          </td></tr>
                      
          <tr><td>&nbsp;</td></tr>      
                
    <%end if%>
  
	
	<!--Verificação do cadastro de licitações-->
	<%if request("origem") = "licit" then  
                      
  		if DepuraOK then
  		
    			Response.Redirect("sysorc_cad_licitacao.asp?"&Request.ServerVariables("QUERY_STRING")&"&DepuraOK="&DepuraOK)
          
  		else%>
  		    <!---------------------------------------
        			<table align="right" cellspacing="2">
        			<tr>
        			<td align="right"><a href=<%="sysorc_cad_licitacao.asp?"&Request.ServerVariables("QUERY_STRING")&"&DepuraOK="&DepuraOK%>><img src="img/btvoltar.gif" border="0"></a></td>
        			</tr>
        			</table>
    			---------------------------------------->
  			
  		<%end if%>

	<%else%>
		
		<table align="left" cellspacing="2">
		<tr>
		    <% if DepuraOK then %>
		        <td align="left"><font color="#FF0000">A planilha não possui erros. </font></td>
		    <% else %>
		        <% ="<script>ApareceDivErro(true);</script>"%>
		    <% end if%>
		<!-----
    <td align="right"><a href="javascript:window.print()"><img src="img/btimprim.gif" border="0"></a></td>
		<td align="right"><a href="orc_principal.asp"><img src="img/btvoltar.gif" border="0"></a></td>
		----->
		</tr>
		</table>
	
	<%end if%>
	<!----------------------------------------->
	
</font>

    
    
</BODY>
</HTML>
    
<%
    Conn.commandtimeout = TempoSQL
    conn.Close
%>


