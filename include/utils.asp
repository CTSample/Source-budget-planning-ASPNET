<%
 
' ==========================================================
' ReadFileUtf8: lê arquivo texto (UTF-8) com ADODB.Stream
' ==========================================================
Function ReadFileUtf8(absPath)
    On Error Resume Next
    Dim stm : Set stm = Server.CreateObject("ADODB.Stream")
    stm.Type = 2 'adTypeText
    stm.Charset = "utf-8"
    stm.Open
    stm.LoadFromFile absPath
    ReadFileUtf8 = stm.ReadText
    stm.Close
    Set stm = Nothing
 
    If Err.Number <> 0 Then
        ReadFileUtf8 = ""
        Err.Clear
    End If
End Function
 
' ==========================================================
' CountMatches: conta ocorrências de uma substring
' ==========================================================
Function CountMatches(haystack, needle)
    Dim pos, count
    count = 0
    pos = InStr(1, haystack, needle, vbTextCompare)
    Do While pos > 0
        count = count + 1
        pos = InStr(pos + Len(needle), haystack, needle, vbTextCompare)
    Loop
    CountMatches = count
End Function
 
' ==========================================================
' Truncate: limita string para exibição
' ==========================================================
Function Truncate(s, maxLen)
    If IsNull(s) Then s = ""
    s = CStr(s)
    If Len(s) <= maxLen Then
        Truncate = s
    Else
        Truncate = Left(s, maxLen) & vbCrLf & "...(truncado)..."
    End If
End Function
 
' ==========================================================
' HttpPostJson: roteia via cpi-proxy.ashx (HttpClient .NET)
' para contornar erro 80072F0C do WinHTTP COM com mTLS.
' Mantém a mesma assinatura para compatibilidade com o código existente.
' ==========================================================
Function HttpPostJson(url, jsonBody, clientId, clientSecret, basicUser, basicPass, ignoreSslErrors, clientCert)
    Dim d : Set d = Server.CreateObject("Scripting.Dictionary")
    On Error Resume Next

    ' Monta URL do proxy local (HTTP sempre, para evitar SSL interno)
    Dim proxyUrl, proxyPort
    proxyPort = Request.ServerVariables("SERVER_PORT")
    If proxyPort = "443" Then proxyPort = "80"
    If proxyPort = "80" Or proxyPort = "" Then
        'proxyUrl = "http://10.7.16.93/SPOHana/include/cpi-proxy.ashx"
        proxyUrl = "http://10.99.40.107/teste/cpi-proxy.ashx"
    Else
        'proxyUrl = "http://10.7.16.93/SPOHana/include:" & proxyPort & "/cpi-proxy.ashx"
        proxyUrl = "http://10.99.40.107/teste:" & proxyPort & "/cpi-proxy.ashx"
    End If

    ' Parâmetros enviados como form-urlencoded ao proxy
    Dim formData
    formData = "url="           & Server.URLEncode(CStr(url)) & _
               "&body="         & Server.URLEncode(CStr(jsonBody)) & _
               "&basicUser="    & Server.URLEncode(CStr(basicUser)) & _
               "&basicPass="    & Server.URLEncode(CStr(basicPass)) & _
               "&clientId="     & Server.URLEncode(CStr(clientId)) & _
               "&clientSecret=" & Server.URLEncode(CStr(clientSecret))

    Dim http : Set http = Server.CreateObject("WinHttp.WinHttpRequest.5.1")
    http.Open "POST", proxyUrl, False
    http.setRequestHeader "Content-Type", "application/x-www-form-urlencoded"
    http.Send formData

    If Err.Number <> 0 Then
        d("Error")   = True
        d("ErrNum")  = Err.Number
        d("ErrDesc") = Err.Description
        Set HttpPostJson = d
        Exit Function
    End If

    Dim proxyStatus
    proxyStatus = http.Status
    Dim responseBody
    responseBody = http.ResponseText

    ' O proxy retorna 500 + "PROXY_ERROR:" quando a chamada externa falha
    If proxyStatus = 500 And Left(responseBody, 11) = "PROXY_ERROR" Then
        d("Error")   = True
        d("ErrNum")  = -1
        d("ErrDesc") = responseBody
        Set HttpPostJson = d
        Exit Function
    End If

    d("Error")             = False
    d("Status")            = proxyStatus
    d("StatusText")        = http.StatusText
    d("Body")              = responseBody
    d("AllResponseHeaders") = http.GetAllResponseHeaders()

    Set HttpPostJson = d
End Function
%>