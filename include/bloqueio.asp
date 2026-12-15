<!--BLOQUEIO ACESSO NÃO AUTORIZADO-->

<%

Perm = true
if ((request.ServerVariables("SCRIPT_NAME")="/spo/plan_planilha3.asp") or (request.ServerVariables("SCRIPT_NAME")="/spo/plan_planilha1.asp") or (request.ServerVariables("SCRIPT_NAME")="/spo/orc_servicoespecial_alt.asp") or (request.ServerVariables("SCRIPT_NAME")="/spo/orc_cons.asp") or (request.ServerVariables("SCRIPT_NAME")="/spo/orc_atualiza_alt.asp") or (request.ServerVariables("SCRIPT_NAME")="/spo/orc_transfplan.asp")) then
    Perm = false
end if

'SQL = "SELECT orc.codun, orc.codadmin, IsNull(orc.codlicitacao,0) as nLicita FROM orcamento orc  WHERE (orc.codlicitacao is null) and (orc.CodOrcamento = "& CodOrcamentoTemp &") and ((orc.codun = "& Session("CodUN") &") or (orc.codadmin = "& Session("CodUN") &"))"
SQL = "SELECT orc.codun, orc.codadmin, IsNull(orc.codlicitacao,0) as nLicita FROM orcamento orc  WHERE (orc.CodOrcamento = "& CodOrcamentoTemp &") and ((orc.codun = "& Session("CodUN") &") or (orc.codadmin = "& Session("CodUN") &"))"
set RsBloqueio=conn.Execute(SQL)


if session("codgrupousuario") < 9 then
      if (RsBloqueio.eof and RsBloqueio.bof) and (CodOrcamentoTemp <> 0) then
      
      	  SQL = "SELECT edicao FROM Orcamento_Usuarios  WHERE (CodOrcamento = "& CodOrcamentoTemp &") and (codusuario="& Session("CodUsuario") &")"
          set RsPerm=conn.Execute(SQL)
          
          'Usuário de outra unidade tentando acessar sem permissão
          if (RsPerm.eof and RsPerm.bof) then
          
          	  Response.redirect("bloqueio_Planilha_Negado.asp")
          
              Response.End
              
          else
              'O usuário só tem permissão de visualização
              if (Perm = false and RsPerm("edicao")=false) then
              
                  Response.redirect("bloqueio_Planilha_Negado.asp")
          
                  Response.End
                  
              end if 
              
          end if   
          
          
      else
      
          if CodOrcamentoTemp <> 0 then
              'Usuário da unidade tentando abrir planilha com licitação
              if ((Perm = false) and (RsBloqueio("nLicita") <> 0)) then
                Response.redirect("bloqueio_Planilha_Negado.asp")
                
                Response.End    
              end if
          end if
      
          
      end if   
end if
%>

<!---------------------------------------------------->