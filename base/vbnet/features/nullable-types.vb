Imports System

Module Program
    Function FindNick(id As Integer) As String
        If id = 1 Then Return "ada"
        Return Nothing
    End Function

    Function NickLength(id As Integer) As Integer
        Dim nickname As String = FindNick(id)
        If nickname Is Nothing Then Return 0
        Return nickname.Length
    End Function

    Sub Main()
        Console.WriteLine(NickLength(1))
        Console.WriteLine(NickLength(9))
    End Sub
End Module
