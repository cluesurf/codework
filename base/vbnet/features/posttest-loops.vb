Imports System

Module Program
    Function CountDigits(number As Integer) As Integer
        Dim remaining As Integer = Math.Abs(number)
        Dim digits As Integer = 0
        Do
            digits += 1
            remaining \= 10
        Loop While remaining > 0
        Return digits
    End Function

    Sub Main()
        Console.WriteLine(CountDigits(0))
        Console.WriteLine(CountDigits(4096))
    End Sub
End Module
