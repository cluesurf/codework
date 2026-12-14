Option Infer On
Imports System
Imports System.Linq

Module Program
    Sub Main()
        Dim numbers = {1, 2, 3}
        Dim doubled = numbers.Select(Function(value) value * 2)
        Dim total = doubled.Sum()
        Console.WriteLine(total)
    End Sub
End Module
