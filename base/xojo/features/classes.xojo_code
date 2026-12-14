Class BankAccount
  Property Owner As String
  Property Balance As Integer

  Sub Constructor(owner As String, opening As Integer)
    Self.Owner = owner
    Self.Balance = opening
  End Sub

  Function Deposit(amount As Integer) As Integer
    Self.Balance = Self.Balance + amount
    Return Self.Balance
  End Function
End Class

Function TestAccounts() As Boolean
  Var ada As New BankAccount("Ada", 100)
  Var linus As New BankAccount("Linus", 100)
  Var updated As Integer = ada.Deposit(50)
  Return (updated = 150) And (linus.Balance = 100)
End Function
