<%@ Language=VBScript %>
<% 

option explicit 
'Response.Expires = -1
Server.ScriptTimeout = 60000000

response.expires = 0 
response.expiresabsolute = #January 1, 1990 00:00:01# 
response.addHeader "pragma","no-cache" 
response.addHeader "cache-control","private" 
Response.CacheControl = "no-cache" 
Response.Buffer = True  

Dim modo
modo = Request.QueryString("modo")
%>
<!-- #include file="freeaspupload.asp" -->
<%


' ****************************************************
' Change the value of the variable below to the pathname
' of a directory with write permissions, for example "C:\Inetpub\wwwroot"
  Dim uploadsDirVar
  uploadsDirVar = "e:\sistemas\spo\upload\planilhas" 
' ****************************************************

' Note: this file uploadTester.asp is just an example to demonstrate
' the capabilities of the freeASPUpload.asp class. There are no plans
' to add any new features to uploadTester.asp itself. Feel free to add
' your own code. If you are building a content management system, you
' may also want to consider this script: http://www.webfilebrowser.com/         text/plain      application/x-www-form-urlencoded

function OutputForm()                             
%>
    <form name="frmSend" method="POST" enctype="multipart/form-data" action="uploadtester.asp?modo=<%=modo%>" onSubmit="return onSubmitForm();">
        <b>Planilha (Selecione o arquivo *.txt criado no módulo projetista):</b> <br><br> 
        <div align="center">
            <input name=attach1 type=file size=35><br>
            
            <!--
            File 2: <input name=attach2 type=file size=35><br>
            File 3: <input name=attach3 type=file size=35><br>
            File 4: <input name=attach4 type=file size=35><br>
            -->
            <br> <br>
            <button type="submit" class="btn btn-success">Enviar</button>
        </div>
    </form>
<%
end function

function TestEnvironment()
    Dim fso, fileName, testFile, streamTest
    TestEnvironment = ""
    Set fso = Server.CreateObject("Scripting.FileSystemObject")
    if not fso.FolderExists(uploadsDirVar) then
        TestEnvironment = "<B>Folder " & uploadsDirVar & " does not exist.</B><br>The value of your uploadsDirVar is incorrect. Open uploadTester.asp in an editor and change the value of uploadsDirVar to the pathname of a directory with write permissions."
        exit function
    end if
    fileName = uploadsDirVar & "\test.txt"
    on error resume next
    Set testFile = fso.CreateTextFile(fileName, true)
    If Err.Number<>0 then
        TestEnvironment = "<B>Folder " & uploadsDirVar & " does not have write permissions.</B><br>The value of your uploadsDirVar is incorrect. Open uploadTester.asp in an editor and change the value of uploadsDirVar to the pathname of a directory with write permissions."
        exit function
    end if
    Err.Clear
    testFile.Close
    fso.DeleteFile(fileName)
    If Err.Number<>0 then
        TestEnvironment = "<B>Folder " & uploadsDirVar & " does not have delete permissions</B>, although it does have write permissions.<br>Change the permissions for IUSR_<I>computername</I> on this folder."
        exit function
    end if
    Err.Clear
    Set streamTest = Server.CreateObject("ADODB.Stream")
    If Err.Number<>0 then
        TestEnvironment = "<B>The ADODB object <I>Stream</I> is not available in your server.</B><br>Check the Requirements page for information about upgrading your ADODB libraries."
        exit function
    end if
    Set streamTest = Nothing
end function

function SaveFiles
    Dim Upload, fileName, fileSize, ks, i, fileKey

    Set Upload = New FreeASPUpload
    Upload.Save(uploadsDirVar)

    SaveFiles = ""
    '''''''SaveFiles = Upload.UploadedFiles(0).FileName
    ks = Upload.UploadedFiles.keys
    if (UBound(ks) <> -1) then
        SaveFiles = "<B>Files uploaded:</B> "
        for each fileKey in Upload.UploadedFiles.keys
            'SaveFiles = SaveFiles & Upload.UploadedFiles(fileKey).FileName & " (" & Upload.UploadedFiles(fileKey).Length & "B) "
			'Julio - 18/07/06-----------------------
			SaveFiles = Upload.UploadedFiles(fileKey).FileName
			'----------------------------------------
         next
    else
        SaveFiles = "The file name specified in the upload form does not correspond to a valid file in the system."
    end if
end function
%>

<HTML>
<HEAD>
<TITLE>SPO</TITLE>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="estilo.css" rel="stylesheet" type="text/css">


<script>
    function PosicionarDiv(visivel){  
      var conteudo = document.getElementById("div1");
      if (visivel){
        conteudo.style.display = "block";
      }
      else{
        conteudo.style.display = "none";
      }
    }
</script>


<style>

#div1 {
        position: absolute; /* posição absoluta ao elemento pai, neste caso o BODY */
        /* Posiciona no meio, tanto em relação a esquerda como ao topo */
        left: 50%; 
        top: 60%;
        margin-left: -150px;
        margin-top: -125px;
        z-index: 1000; /* Faz com que fique sobre todos os elementos da página */
}

</style>
<script>
function onSubmitForm() {
    PosicionarDiv(true);
    var formDOMObj = document.frmSend;
    if (formDOMObj.attach1.value == "" && formDOMObj.attach2.value == "" && formDOMObj.attach3.value == "" && formDOMObj.attach4.value == "" )
        alert("Please press the browse button and pick a file.")
    else
        return true;
    return false;
}
</script>

</HEAD>

<BODY>

<div>
        <div class="nav_SPO">
            <nav class="nav nav-tabs fixed-top">
                <a href="inicio.asp" class="nav-item nav-link">Início</a>
                <a href="ins_criterios_pes.asp" class="nav-item nav-link">Insumos</a>
                <a href="srv_criterios_pes.asp" class="nav-item nav-link">Serviços</a>
                <a href="orc_principal.asp" class="nav-item nav-link active">Planilhas</a>
                <a href="sysorc_principal.asp" class="nav-item nav-link">Licitações</a>
                <a href="user.asp" class="nav-item nav-link">&nbsp;&nbsp;&nbsp;<img src="img/user.png" width="27px"></a>
            </nav>
        </div>
    </div>
    
    <div style="background-color:#fff;width: 55%;align:center;height: 90%;margin: auto;-webkit-border-radius:20px;">
    
        <div style="background-color:#396da0; font-size:20px; color: #fff; height: 50px; -webkit-border-top-right-radius:20px;-webkit-border-top-left-radius:20px;align-items: center;display: flex;flex-direction: row;flex-wrap: wrap;justify-content: center;">
            Planilha para Orçamento - Importação de Planilha Projetista
        </div>
        
        
        <div style="background-color:#fff;padding: 5px;width: 100%;align:center;height: 90%;margin: auto;">
        
        

                      <br><br>
                      <!--<div style="border-bottom: #A91905 2px solid;font-size:16">Upload files to your server</div>-->
                      <%
                      Dim diagnostics
                      
                      if Request.ServerVariables("REQUEST_METHOD") <> "POST" then
                          diagnostics = TestEnvironment()
                          if diagnostics<>"" then
                              response.write "<div style=""margin-left:20; margin-top:30; margin-right:30; margin-bottom:30;"">"
                              response.write diagnostics
                              response.write "<p>After you correct this problem, reload the page."
                              response.write "</div>"
                          else
                              response.write "<div align=""center"">"
                              OutputForm()
                              response.write "</div>"
                          end if
                      else
                          response.write "<div style=""margin-left:150"">"
                          OutputForm()
                      	
                      	'Julio - 18/07/06-----------------------
                      	Dim arquivo, arq
                        Dim fso
                        Set fso = CreateObject("Scripting.FileSystemObject")
                        
                      	arquivo = SaveFiles()
                        arq = "e:\sistemas\spo\upload\planilhas\" & session("codusuario") &".txt"
                         
                        If fso.FileExists(arq) Then
                            fso.DeleteFile arq
                        end if
                                       
                        fso.MoveFile "e:\sistemas\spo\upload\planilhas\"& arquivo, "e:\sistemas\spo\upload\planilhas\"& session("codusuario") &".txt"
                        
                      	
                      	if (Trim(modo) = "importar") then
                      		Response.Redirect("import.asp?arq="&arquivo&"&CodOrcamento="&Session("CodOrcamImport"))
                      	else
                      		'Response.Redirect("import_proj.asp?arq="&arquivo&"&CodOrcamento="&Session("CodOrcamImport"))
                          Response.Redirect("import_proj.asp?CodOrcamento="&Session("CodOrcamImport"))
                          
                      	end if
                      	'----------------------------------------
                      
                      '    response.write SaveFiles()
                          response.write "<br><br></div>"
                      end if
                      
                      
                     
                      
                      %>
        
        
        </div>
        
        
</div>
        
        
<!--
<div style="border-top: #A91905 2px solid;font-size:10">Powered by <A HREF="http://www.freeaspupload.net/" style="color:black">Free ASP Upload</A></div>
-->
</BODY>
</HTML>

<div id="div1" style="position: absolute;border-style:solid;border-width:thin;border-color:#555555">
    <table border="0" cellpadding="0" cellspacing="0" width="250" bgcolor="#EEEEEE" style="font-size:25px;font-family:Verdana, Arial, Helvetica, sans-serif;color:#555555">
      <tr>
        <td>&nbsp;&nbsp;<img src="img/aguarde.gif"></td>
        <td>&nbsp;<i>Aguarde...</i></td>
      </tr>
    </table>                            
</div>

<script>
    var conteudo = document.getElementById("div1");
    conteudo.style.display = "none";
</script>
