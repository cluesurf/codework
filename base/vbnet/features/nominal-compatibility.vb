Imports System

Public Structure Account
    Public ReadOnly Id As Integer
    Public Sub New(id As Integer)
        Me.Id = id
    End Sub
End Structure

Public Structure Customer
    Public ReadOnly Id As Integer
    Public Sub New(id As Integer)
        Me.Id = id
    End Sub
End Structure

Module Program
    Function CloseAccount(account As Account) As String
        Return $"closed-{account.Id}"
    End Function

    Sub Main()
        Console.WriteLine(CloseAccount(New Account(1)))
        ' CloseAccount(New Customer(1)) ' BC30311: Value of type 'Customer' cannot be converted to 'Account'.
    End Sub
End Module
