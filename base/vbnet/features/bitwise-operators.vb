Imports System

Module Program
    Sub Main()
        Dim maskA As Integer = &B1100
        Dim maskB As Integer = &B1010
        Dim bitAnd As Integer = maskA And maskB
        Dim bitOr As Integer = maskA Or maskB
        Dim bitXor As Integer = maskA Xor maskB
        Dim bitNot4 As Integer = (Not maskA) And &B1111
        Console.WriteLine($"{bitAnd}, {bitOr}, {bitXor}, {bitNot4}")
    End Sub
End Module
