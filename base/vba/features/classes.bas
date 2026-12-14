' Class module: BankAccount.cls
Option Explicit

Public Owner As String
Public Balance As Double

Public Function Deposit(ByVal amount As Double) As Double
    Balance = Balance + amount
    Deposit = Balance
End Function

' Standard module caller:
Public Sub DemoAccounts()
    Dim a As New BankAccount, b As New BankAccount
    a.Owner = "Ada": b.Owner = "Lin"
    Debug.Print a.Deposit(50), b.Balance ' 50, 0
End Sub
