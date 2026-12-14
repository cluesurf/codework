Imports System

Module Program
    Function DisplayName(nickname As String) As String
        If nickname Is Nothing Then
            Return "guest"
        End If
        Return nickname
    End Function

    Sub Main()
        Dim nickname As String = Nothing
        Console.WriteLine(DisplayName(nickname))
        Console.WriteLine(DisplayName("Ada"))
    End Sub
End Module
