Class BankAccount
    Public Owner
    Public Balance

    Public Function Deposit(amount)
        Balance = Balance + amount
        Deposit = Balance
    End Function
End Class

Dim a1, a2
Set a1 = New BankAccount : a1.Owner = "Ada" : a1.Balance = 100
Set a2 = New BankAccount : a2.Owner = "Lin" : a2.Balance = 100
WScript.Echo a1.Deposit(50) ' 150
WScript.Echo a2.Balance     ' 100
