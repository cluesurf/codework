Imports System

Module Program
    Function Halvings(number As Integer) As Integer
        Dim value As Integer = number
        Dim steps As Integer = 0
        While value > 1
            value \= 2
            steps += 1
        End While
        Return steps
    End Function

    Sub Main()
        Console.WriteLine(Halvings(16))
        Console.WriteLine(Halvings(1))
    End Sub
End Module
