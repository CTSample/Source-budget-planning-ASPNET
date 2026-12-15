<!--#include file="include/ASPTimeOut.inc" -->
<!--#include file="include/DBConnect.inc"-->

<%
'--------------------------------------------------------------------------------------------------
  '	Criado Por: Julio
  '	Data......: 05/03/2020
  '	Atualizado: 
  '	Por.......: 
  '	Descrição.: Alteração de dados de planilhas/licitações
  '------------------------------------------------------------------------------------------------
  
oq = Request("oq")
co = Request("co")
novadescr = Request("valor")
novoi0 = Request("valor")
unAutor = Request("valor")
unCria = Request("valor")
unCriaPlan = Request("valor")
novoi02 = right(novoi0,4) & left(novoi0,2) 

Sql = "select * from orcamento where CodOrcamento=" & co
set rs_orc = Conn.Execute(sql)

IDLic = rs_orc("codlicitacao") 
OBJLic = rs_orc("descricao")
i0Lic  = rs_orc("DataI0")

%>

<html>
<title></title>
<body>


<%    
      On Error Resume Next
      
            if oq = "Descr" then 
             
                if Len(novadescr) > 0 then
                
                    'Seta o log-----------------------------------------------------
                    Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','OBJETO',"& IDLic &","& Session("codUsuario") &",'"& OBJLic &"',getdate())"
                    Conn.Execute(sql)
                    '---------------------------------------------------------------
            
                    SQL = "UPDATE SysOrcLicitacao SET Titulo='" & novadescr & "' where CodOrcamento=" & co
                    
                    conn.Execute(SQL)
                    'response.write(SQL & "<br>")
                    SQL = "UPDATE Orcamento SET Descricao='" & novadescr & "' where CodOrcamento=" & co
                    'response.write(SQL)
                    conn.Execute(SQL)
                
                end if
                
            elseif  oq = "i0" then
            
                if novoi02 > 0 then
                
                    'Seta o log-----------------------------------------------------
                    Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','i0',"& IDLic &","& Session("codUsuario") &",'"& i0Lic &"',getdate())"
                    Conn.Execute(sql)
                    '---------------------------------------------------------------
            
                    SQL = "UPDATE SysOrcLicitacao SET MesAnoLicitacao='" & novoi0 & "' where CodOrcamento=" & co
                    
                    conn.Execute(SQL)
                    
                    SQL = "UPDATE Orcamento SET Datai0='" & novoi02 & "' where CodOrcamento=" & co
                    
                    conn.Execute(SQL)
                
                end if
                
            elseif  oq = "unAut" then
            
                if unAutor > 0 then
                
                    'Seta o log-----------------------------------------------------
                    Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('SysOrcLicitacao','Unid. Autorizada',"& IDLic &","& Session("codUsuario") &",'',getdate())"
                    Conn.Execute(sql)
                    '---------------------------------------------------------------
            
                    SQL = "UPDATE SysOrcLicitacao SET CodUNAutoriz=" & unAutor & " where CodOrcamento=" & co
                    response.write(SQL)
                    conn.Execute(SQL)
                
                end if
                
            elseif  oq = "unCria" then
            
                if unCria > 0 then
                
                    'Seta o log-----------------------------------------------------
                    Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('Contratacao','Unid. Criadora',"& IDLic &","& Session("codUsuario") &",'',getdate())"
                    Conn.Execute(sql)
                    '---------------------------------------------------------------
            
                    SQL = "UPDATE SysOrcLicitacao SET CodUNCria=" & unCria & " where CodOrcamento=" & co
                    response.write(SQL)
                    conn.Execute(SQL)
                
                end if
                
            elseif  oq = "unCriaPlan" then
            
                if unCriaPlan > 0 then
                
                    'Seta o log-----------------------------------------------------
                    Sql = "Insert into Log (Tabela,Acao,ID_Tab,ID_User,Motivo,Data) values ('Orcamento','Unid. Criadora',"& IDLic &","& Session("codUsuario") &",'',getdate())"
                    Conn.Execute(sql)
                    '---------------------------------------------------------------
            
                    SQL = "UPDATE Orcamento SET codun=" & unCriaPlan & " where CodOrcamento=" & co
                    response.write(SQL)
                    conn.Execute(SQL)
                
                end if
                
            end if
                                            
      If Err.Number <> 0 Then
      
          Response.Write ("Erro ") &Err.Number&"." &Err.Description&"."
      
      End if
      
%>

<script>
window.opener.location.reload(false);
window.close();
</script>

</body>
<html>
