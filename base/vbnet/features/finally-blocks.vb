Imports System
Imports System.Collections.Generic

Module Program
    Sub RunWithCleanup(shouldFail As Boolean, log As List(Of String))
        Try
            log.Add("open")
            If shouldFail Then Throw New InvalidOperationException("boom")
        Finally
            log.Add("closed")
        End Try
    End Sub

    Sub Main()
        Dim okLog As New List(Of String)()
        RunWithCleanup(False, okLog)
        Console.WriteLine(String.Join(", ", okLog))

        Dim failLog As New List(Of String)()
        Try
            RunWithCleanup(True, failLog)
        Catch
        End Try
        Console.WriteLine(String.Join(", ", failLog))
    End Sub
End Module
