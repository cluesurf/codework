Imports System

Module Program
    Function Process(ok1 As Boolean, ok2 As Boolean) As String
        Dim status As String = "ok"
        If Not ok1 Then
            status = "err1"
            GoTo Cleanup
        End If
        If Not ok2 Then
            status = "err2"
            GoTo Cleanup
        End If
Cleanup:
        Return status & "+cleaned"
    End Function

    Sub Main()
        Console.WriteLine(Process(True, True))
        Console.WriteLine(Process(False, True))
    End Sub
End Module
