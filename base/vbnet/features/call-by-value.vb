Imports System

Module Program
    Function AddTenLocally(ByVal amount As Integer) As Integer
        amount = amount + 10
        Return amount
    End Function

    Sub Main()
        Dim price As Integer = 50
        Dim updated As Integer = AddTenLocally(price)
        Console.WriteLine($"returned={updated}, price={price}")
    End Sub
End Module
