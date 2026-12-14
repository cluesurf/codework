Imports System

Public Class ParseError
    Inherits Exception
    Public Sub New(message As String)
        MyBase.New(message)
    End Sub
End Class

Public Class ConfigError
    Inherits Exception
    Public Sub New(message As String, cause As Exception)
        MyBase.New(message, cause)
    End Sub
End Class

Module Program
    Function LoadConfigPort(text As String) As Integer
        Try
            Dim port As Integer
            If Not Integer.TryParse(text, port) Then Throw New ParseError($"Bad integer: {text}")
            Return port
        Catch cause As ParseError
            Throw New ConfigError($"Invalid port: {text}", cause)
        End Try
    End Function

    Sub Main()
        Console.WriteLine(LoadConfigPort("8080"))
        Try
            LoadConfigPort("abc")
        Catch failure As ConfigError
            Console.WriteLine($"{failure.GetType().Name} caused by {failure.InnerException.GetType().Name}")
        End Try
    End Sub
End Module
