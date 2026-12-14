Imports System

Module Program
    Function FirstEven(numbers As Integer()) As Integer
        For Each number As Integer In numbers
            If number Mod 2 = 0 Then
                Return number
            End If
        Next
        Return -1
    End Function

    Sub Main()
        Console.WriteLine(FirstEven({1, 3, 8, 10}))
        Console.WriteLine(FirstEven({1, 3, 5}))
    End Sub
End Module
