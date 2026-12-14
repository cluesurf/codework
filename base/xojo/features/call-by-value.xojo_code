Function AddTenLocally(amount As Integer) As Integer
  amount = amount + 10
  Return amount
End Function

Function TestByValue() As Boolean
  Var price As Integer = 50
  Var result As Integer = AddTenLocally(price)
  Return (result = 60) And (price = 50)
End Function
