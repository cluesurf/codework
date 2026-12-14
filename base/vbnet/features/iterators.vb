Imports System
Imports System.Collections.Generic
Imports System.Linq

Module Program
    Function OddSquareSum(numbers As IEnumerable(Of Integer)) As Integer
        Return numbers.
            Where(Function(value) value Mod 2 <> 0).
            Select(Function(value) value * value).
            Sum()
    End Function

    Sub Main()
        Console.WriteLine(OddSquareSum({1, 2, 3, 4, 5}))
    End Sub
End Module
