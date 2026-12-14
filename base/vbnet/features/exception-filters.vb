Imports System

Public Class HttpError
    Inherits Exception
    Public ReadOnly StatusCode As Integer

    Public Sub New(statusCode As Integer)
        MyBase.New($"HTTP {statusCode}")
        Me.StatusCode = statusCode
    End Sub
End Class

Module Program
    Function HandleHttpStatus(code As Integer) As String
        Try
            Throw New HttpError(code)
        Catch failure As HttpError When failure.StatusCode = 404
            Return "not found"
        End Try
    End Function

    Sub Main()
        Console.WriteLine(HandleHttpStatus(404))
        Try
            HandleHttpStatus(500)
        Catch unhandled As HttpError
            Console.WriteLine($"propagated {unhandled.StatusCode}")
        End Try
    End Sub
End Module
