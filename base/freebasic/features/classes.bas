Type BankAccount
    owner As String
    balance As Double
    Declare Function deposit(ByVal amount As Double) As Double
End Type

Function BankAccount.deposit(ByVal amount As Double) As Double
    This.balance += amount
    Return This.balance
End Function

Dim As BankAccount ada = Type("Ada", 100.0)
Dim As BankAccount grace = Type("Grace", 200.0)
ada.deposit(50.0)
Print ada.balance, grace.balance
