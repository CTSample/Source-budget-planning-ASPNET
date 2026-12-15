<!--#include file="include/DBConnect.inc"-->
<%
	'Criado por: Alexandre A. Schritzmeyer
	'Em: 19/02/1999
	'Última alteração: 31/03/2014
	'Por: Julio
	'Executa a procedure de pesquisa de usuário por senha e matrícula.
	'Valida o usuário e cria os sessions necessários para sua navegação.
%>


<html>
				<head>
				<title></title>
				<meta http-equiv="pragma" content="no-cache">
				<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
        <link href="estilo.css" rel="stylesheet" type="text/css">
				
				</head>
				<body>
				
				<%Session("menu") = "Inicio"%>
        <!--#include file="_menu.asp"-->
        
        <div style="background-color:#fff;width: 50%;align:center;height: 50%;margin: auto;-webkit-border-radius:20px;">
    
            <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
                SPO
            </div>
            
            
            <div align="center" style="background-color:#fff;padding: 30px;width: 100%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
            
            
            
<%
     
	Response.Expires= 0
	Session("codUsuario") = ""
	Session("codUN") = ""
	Session("UnidadeNegocio") = ""
  Session("codgrupousuario") = ""

    Set RSDataAtual = Conn.Execute("select convert(varchar(10), getDate(), 103) DataAtual")
    Session("DataAtual") = RSDataAtual("DataAtual")
    Session("AnoMes") = Right(RSDataAtual("DataAtual"), 4) & Mid(RSDataAtual("DataAtual"),4,2)
    Session("MesAno") = Right(RSDataAtual("DataAtual"), 7)
    Session("CaminhoSPO") = "E:\SISTEMAS\SPOHANA"
    
    TEMPXX = Mid(Request.ServerVariables("LOGON_USER"),inStr(Request.ServerVariables("LOGON_USER"),"\")+1,Len(Request.ServerVariables("LOGON_USER")))
	
	if request("modo") = "AD" then
	
        login = Mid(Request.ServerVariables("LOGON_USER"),inStr(Request.ServerVariables("LOGON_USER"),"\")+1,Len(Request.ServerVariables("LOGON_USER")))
        
        Set RS = Conn.Execute("select u.*, un.coddiret, CONVERT(date, validade) as valid, CONVERT(date, getdate()) as dataatual from usuario u, unidadenegocio un where desativado=0 and (un.codun=u.codun) and (replace(email,'@sabesp.com.br','')='" & login & "')")
        
  else
  
      'Julio - 16/08/2006--------------------
      	matricula = Trim(request.form("matricula"))
      	if len(matricula) < 7 then
      		matricula = String(7-len(matricula),"0") + matricula
      	end if
      	'--------------------------------------
	
        Set RS = Conn.Execute("select u.*, un.coddiret, CONVERT(date, validade) as valid, CONVERT(date, getdate()) as dataatual from usuario u, unidadenegocio un where (un.codun=u.codun) and (matricula='" & matricula & "') and (senha='" & ucase(request("senha")) & "')")  
  
  end if      
	
	if not rs.eof then

    '22/05/2017 - Julio - Verifica a validade do acesso do usuário
    if ((rs("valid") >= rs("dataatual")) or (rs("codgrupousuario") = 0)) then 
    		Session("codUsuario") = rs("codusuario")
            Session("Acessos") = rs("Acessos") 
    		Session("codUN") = rs("codun")
    		Session("coddiret") = rs("coddiret")
    		'Session("UnidadeNegocio") = rs("localtrabalho")
    		Session("codgrupousuario") = rs("codgrupousuario")
    		
    		Session("menu") = "Inicio"
            
            Set RS_i0Atual = Conn.Execute("select max(anomes) as anomes from banco.dbo.FechamentoMes where Status='F'")
            Session("i0Atual") = RS_i0Atual("anomes")
    		
    		
    		
    		'if TEMPXX <> "jcesarsilva" then
    		'if rs("matricula") <> "0438921" then
    		''    Response.write("Sistema indisponível!")
    		''    Session("codUsuario") = ""
    		''    Response.End
    		'end if 
    		
    		Application("UsuariosAtuais")=Application("UsuariosAtuais")+Session.Sessionid+","
    		Conn.Execute("UPDATE Usuario SET sessionid="& Session.SessionID &", startlogin = getDate() WHERE codusuario="&Session("codUsuario"))
    	  
    	  if (CDATE(rs("valid")) - CDATE(now)) < 7 then
    	      Response.Redirect("inicio.asp?valid=fim") 
            'response.write("<script>alert('A validade do seu acesso está expirando. O gerente da unidade deve renovar seu acesso no link AUTORIZAÇÃO (GERENTE), na página inicial do sistema.')</script>")
        else
            Response.Redirect("inicio.asp")
        end if 
        
        RS_i0Atual.close
        set RS_i0Atual=nothing
    		
    else
        %>
        
              <h3 style="color:f00"><b>Seu Acesso expirou!</b></h3><br>
              
              <h5>Solicite ao <b>seu gerente</b> que renove o seu acesso através da opção "Autorização", na tela inicial do SPO.</h5>
              <h5>Por instruções da Auditoria, os acessos ao Sistema SPO devem ser renovados a cada seis meses.</h5>
              <h5>Qualquer dúvida, entre em contato através do e-mail <b>bancodeprecos@sabesp.com.br</b>.</h5>
        
        <%
    end if
    		
    rs.close
    set rs=nothing
    
 	Else
	
		Session("Error") = true
		%>
			
				
				            <br><br>
				           <h4><b>Seu acesso ao sistema foi negado.</b></h4>
                   <br>
                   <a href="Default.asp" target="_top">Tente novamente!</a>
        					 <br>
				
		<%
 	
	 End If
	 
 RSDataAtual.Close()
 Conn.Close()           
%>


      </div>
	</div>
	
	</body>
</html>
