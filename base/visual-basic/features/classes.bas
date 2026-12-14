Option Explicit

' Class module: BankAccount.cls
Public Owner As String
Public Balance As Currency

Public Function Deposit(ByVal Amount As Currency) As Currency
    Balance = Balance + Amount
    Deposit = Balance
End Function

' Standard module caller:
' Dim A As New BankAccount, B As New BankAccount
' A.Owner = "Ada": B.Owner = "Lin"
' Debug.Print A.Deposit(50), B.Balance ' 50  0
