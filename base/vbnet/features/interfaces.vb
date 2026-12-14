Imports System

Public Interface IGreeter
    Function Greet(name As String) As String
End Interface

Public Class FriendlyGreeter
    Implements IGreeter

    Public Function Greet(name As String) As String Implements IGreeter.Greet
        Return $"Hello, {name}!"
    End Function
End Class

Module Program
    Sub Main()
        Dim greeter As IGreeter = New FriendlyGreeter()
        Console.WriteLine(greeter.Greet("Ada"))
    End Sub
End Module
