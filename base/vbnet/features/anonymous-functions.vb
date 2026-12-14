Imports System

Module Program
    Function MakeAdder(stepAmount As Integer) As Func(Of Integer, Integer)
        Return Function(value As Integer) value + stepAmount
    End Function

    Sub Main()
        Dim addFive As Func(Of Integer, Integer) = MakeAdder(5)
        Console.WriteLine(addFive(7))
        Console.WriteLine(MakeAdder(10)(3))
    End Sub
End Module
