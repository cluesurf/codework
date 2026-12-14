Option Explicit

Public Function Connect(ByVal Host As String, ByVal Port As Long, ByVal Tls As Boolean) As String
    Dim Scheme As String
    If Tls Then Scheme = "https" Else Scheme = "http"
    Connect = Scheme & "://" & Host & ":" & CStr(Port)
End Function

Public Sub Main()
    Debug.Print Connect(Tls:=True, Port:=443, Host:="example.com") ' https://example.com:443
End Sub
