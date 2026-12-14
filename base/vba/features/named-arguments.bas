Option Explicit

Public Function Connect(ByVal host As String, ByVal port As Long, ByVal tls As Boolean) As String
    Dim scheme As String
    scheme = IIf(tls, "https", "http")
    Connect = scheme & "://" & host & ":" & CStr(port)
End Function

Public Sub DemoConnect()
    Debug.Print Connect(tls:=True, port:=443, host:="example.com")
End Sub
