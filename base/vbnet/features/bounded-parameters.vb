Imports System

Public Class Token
End Class

Module Program
    Function Largest(Of T As IComparable(Of T))(first As T, second As T) As T
        Return If(first.CompareTo(second) >= 0, first, second)
    End Function

    Sub Main()
        Console.WriteLine(Largest(7, 12))
        Console.WriteLine(Largest("apple", "pear"))
        ' Largest(New Token(), New Token()) ' BC32044: Type argument 'Token' does not implement 'IComparable(Of Token)'.
    End Sub
End Module
