<!--#include file="include/DBConnect.inc"-->

<%IF session("codgrupousuario")="10" THEN
         
                          
        sql = "select id, RC_SiiS from SysOrcLicitacao where Fechada=1 and id > 10134 order by id"
        set rs=conn.execute(sql)
        
        Do While Not rs.EOF
        
            SQL = "PlanilhaSGC_XML " & rs("RC_SiiS") & ", '" & rs("id") & "'"
            conn.Execute(SQL)
            
        rs.MoveNext
  	    Loop
                                  		 
  rs.Close() 

     
end if
%>
