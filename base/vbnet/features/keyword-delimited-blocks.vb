Imports System

Module Program
    Function ClassifySign(n As Integer) As String
        If n > 0 Then
            Return "positive"
        ElseIf n < 0 Then
            Return "negative"
        Else
            Return "zero"
        End If
    End Function

    Sub Main()
        Console.WriteLine(ClassifySign(5))
        Console.WriteLine(ClassifySign(-2))
        Console.WriteLine(ClassifySign(0))
    End Sub
End Module
