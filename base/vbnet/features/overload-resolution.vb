Imports System

Module Program
    Overloads Function Describe(value As Integer) As String
        Return $"int: {value}"
    End Function

    Overloads Function Describe(value As String) As String
        Return $"text: {value}"
    End Function

    Overloads Function Describe(first As Integer, second As Integer) As String
        Return $"pair: {first + second}"
    End Function

    Sub Main()
        Console.WriteLine(Describe(42))
        Console.WriteLine(Describe("hi"))
        Console.WriteLine(Describe(3, 4))
    End Sub
End Module
