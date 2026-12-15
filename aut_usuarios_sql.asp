<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 10/10/2018
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Alteração de dados dos usuários pelo gerente
  '------------------------------------------------------------------------------------------------
  
CodUsuario = Request("CodUsuario")
NivelAcesso = request("NivelAcesso")



gerente = Request.ServerVariables("LOGON_USER")
gerente = Right(gerente,len(gerente)-inStr(gerente,"\"))
       
sql = "select top 1 LoginGerente, NomeGerente, DATALENGTH(nome) as tamSigla, nome, left(nome,2) as super from UnidadeNegocio where LoginGerente='"& gerente &"' order by nome"
set rsGerente=conn.execute(sql)

if rsGerente.eof then
   %> Você não está cadastrado como gerente! <%
   rsGerente.Close()

else

    %>
    
    <html>
    <title></title>                                                                     
    <body>
    
    
    <%    
          if ((NivelAcesso = "A") or (NivelAcesso = "N")) then
          
              if ((rsGerente("tamSigla")=2) or (rsGerente("super")="EP")) then   
              
                  if NivelAcesso = "A" then  
                        SQL = "UPDATE DownloadBancos SET Autorizado=1, AutorizPorNome='"& rsGerente("NomeGerente") &"', AutorizPorLogin='"& rsGerente("LoginGerente") &"', AutorizData=GetDate() where AutorizData is Null and codusuario=" & CodUsuario
                  else
                        SQL = "UPDATE DownloadBancos SET Autorizado=0, AutorizPorNome='"& rsGerente("NomeGerente") &"', AutorizPorLogin='"& rsGerente("LoginGerente") &"', AutorizData=GetDate() where AutorizData is Null and codusuario=" & CodUsuario
                  end if
                  conn.Execute(SQL)
                  
                  'Utiliza o aplicativo para enviar e-mail ao colaborador
                  Set wshShell = CreateObject ("WSCript.shell")
                  
                  if NivelAcesso = "A" then
                    wshshell.run "e:\Sistemas\SPO\ProgRelat\SPO_EnvioEmail.exe " & CodUsuario & " FuncA"
                  else
                    wshshell.run "e:\Sistemas\SPO\ProgRelat\SPO_EnvioEmail.exe " & CodUsuario & " FuncN"
                  end if
                  
                  set wshshell = nothing
                  
              end if
              
          else
              SQL = "UPDATE usuario SET codgrupousuario="& NivelAcesso &" where codusuario=" & CodUsuario
              rs = conn.Execute(SQL)
          end if
          
          rsGerente.Close()
    %>
    
    <script>
    window.opener.location.reload(false);
    window.close();
    </script>
    
    </body>
    <html>

<% end if %>
