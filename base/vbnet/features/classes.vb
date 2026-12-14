Imports System

Public Class BankAccount
    Public ReadOnly Owner As String
    Public Balance As Integer

    Public Sub New(owner As String, initialBalance As Integer)
        Me.Owner = owner
        Balance = initialBalance
    End Sub

    Public Function Deposit(amount As Integer) As Integer
        Balance += amount
        Return Balance
    End Function
End Class

Module Program
    Sub Main()
        Dim alice As New BankAccount("Alice", 100)
        Dim bob As New BankAccount("Bob", 20)
        Console.WriteLine(alice.Deposit(50))
        Console.WriteLine(bob.Balance)
    End Sub
End Module
