Option Strict On
Imports System

Module Program
    Function LineTotal(unitPrice As Integer, quantity As Integer) As Integer
        Return unitPrice * quantity
    End Function

    Sub Main()
        Console.WriteLine(LineTotal(15, 3))
    End Sub
End Module
