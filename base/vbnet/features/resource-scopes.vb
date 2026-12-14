Imports System
Imports System.Collections.Generic

Public NotInheritable Class MockLock
    Implements IDisposable
    Private ReadOnly log As List(Of String)

    Public Sub New(log As List(Of String))
        Me.log = log
        log.Add("acquired")
    End Sub

    Public Sub Dispose() Implements IDisposable.Dispose
        log.Add("released")
    End Sub
End Class

Module Program
    Sub Main()
        Dim normalLog As New List(Of String)()
        Using New MockLock(normalLog)
            normalLog.Add("work")
        End Using
        Console.WriteLine(String.Join(", ", normalLog))

        Dim errorLog As New List(Of String)()
        Try
            Using New MockLock(errorLog)
                Throw New InvalidOperationException("failed")
            End Using
        Catch
        End Try
        Console.WriteLine(String.Join(", ", errorLog))
    End Sub
End Module
