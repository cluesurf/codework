Imports System

Module Program
    Function ApplyTwice(transform As Func(Of Integer, Integer), value As Integer) As Integer
        Return transform(transform(value))
    End Function

    Sub Main()
        Console.WriteLine(ApplyTwice(Function(x) x + 3, 4))
        Console.WriteLine(ApplyTwice(Function(x) x * 2, 3))
    End Sub
End Module
