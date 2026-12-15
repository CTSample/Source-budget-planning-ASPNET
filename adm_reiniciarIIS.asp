<%

on error resume next



Dim comando
comando = "iisreset /restart"

Set shell = Server.CreateObject("Shell.Application")
shell.ShellExecute "cmd.exe", comando, "", "runas", 1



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

%>