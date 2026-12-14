Option Strict On
Option Explicit On

Imports System

Public Module TestHarness
    Public Sub Main(args As String())
        Dim iterations As Integer = 1
        Dim index As Integer = 0
        While index < args.Length
            If args(index) = "--iterations" AndAlso index + 1 < args.Length Then
                Dim parsed As Integer
                If Integer.TryParse(args(index + 1), parsed) AndAlso parsed > 0 Then
                    iterations = parsed
                End If
                index += 2
            Else
                index += 1
            End If
        End While

        Dim message As String = String.Empty
        For i As Integer = 1 To iterations
            message = Code.Greet()
        Next
        Console.WriteLine(message)
    End Sub
End Module
