Imports System

Module Program
    Function Connect(host As String, port As Integer, tls As Boolean) As String
        Dim scheme As String = If(tls, "https", "http")
        Return $"{scheme}://{host}:{port}"
    End Function

    Sub Main()
        Console.WriteLine(Connect(tls:=True, port:=443, host:="example.com"))
    End Sub
End Module
