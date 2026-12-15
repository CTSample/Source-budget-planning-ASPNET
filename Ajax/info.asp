<!--#include virtual="/spohana/include/DBConnect.inc"-->

<%

'Traz a acentuação corretamente.
Response.Charset="ISO-8859-1"                                                                                                             

codorcamento = request("codorcamento")
CodFrente = Left(request("CodFrente"),6) & "00"
Counter = Right(request("CodFrente"),2)
tipo = request("tipo")

if tipo = "quant" then
    resposta = ""
    
    sql = "select CONVERT(varchar, f.dtUltAlt, 103) as dtUltAlt, u1.nome, u2.nome as nomeValor, se.dtValor, u3.nome as nomeCriador, se.dtCriacao"
    sql = sql + " from FrenteServico f"
    sql = sql + " left join servicoespecial se on f.codservico=se.codservicoespecial and f.CodOrcamento=se.CodOrcamento"
    sql = sql + " left join usuario u1 on u1.codusuario=f.userultalt"
    sql = sql + " left join usuario u2 on u2.codusuario=se.userValor"
    sql = sql + " left join usuario u3 on u3.codusuario=se.criador"
    sql = sql + " where f.CodOrcamento="& codorcamento &" and f.CodFrente=" & CodFrente &" and f.Counter=" & Counter
    
    set result = Conn.Execute(sql)
    
    if not isnull(result("nome")) then
        resposta = "<b>Quantidade:</b><br>" & result("nome") &"<br>"& result("dtUltAlt")
    end if
    
    if not isnull(result("nomeCriador")) then
        if resposta <> "" then
            resposta = resposta & "<hr>" & "<b>Criação Serv. Especial:</b><br>" & result("nomeCriador")&"<br>"& result("dtCriacao")
        else
            resposta = "<b>Criação Serv. Especial:</b><br>" & result("nomeCriador")&"<br>"& result("dtCriacao")
        end if
    end if
    
    if not isnull(result("nomeValor")) then
        if resposta <> "" then
            resposta = resposta & "<hr>" & "<b>Valor Serv. Especial:</b><br>" & result("nomeValor")&"<br>"& result("dtValor")
        else
            resposta = "<b>Valor Serv. Especial:</b><br>" & result("nomeValor")&"<br>"& result("dtValor")
        end if
    end if
    
    
    
    response.write(resposta)
    
end if

if tipo = "GM" then
    sql = "select o.dtGM as dtUltAlt, u.nome, s.DescrComp from OrcamentoFrente o inner join SiiSGrpMercad s on s.GrpMercad=o.GrpMercad inner join usuario u on u.codusuario=o.userGM where o.CodOrcamento="& codorcamento &" and o.CodFrente=" & CodFrente
    set result = Conn.Execute(sql)
    
    response.write(result("DescrComp") &"<hr>" & result("nome") &"<br>"& result("dtUltAlt"))
end if

%>


            

            
            
      
                        
                        
                        
        
                  