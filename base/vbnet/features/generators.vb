Imports System
Imports System.Collections.Generic
Imports System.Linq

Module Program
    Iterator Function Fibonacci() As IEnumerable(Of Integer)
        Dim previous As Integer = 0
        Dim current As Integer = 1
        While True
            Yield previous
            Dim nextValue As Integer = previous + current
            previous = current
            current = nextValue
        End While
    End Function

    Sub Main()
        Dim firstSix As Integer() = Fibonacci().Take(6).ToArray()
        Console.WriteLine(String.Join(", ", firstSix))
    End Sub
End Module
