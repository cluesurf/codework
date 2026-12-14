Imports System

Module Program
    Sub Main()
        Const port As Integer = 8080
        Dim nextPort As Integer = port + 1
        ' port = 9090 ' BC30074: Constant cannot be the target of an assignment.
        Console.WriteLine(nextPort)
    End Sub
End Module
