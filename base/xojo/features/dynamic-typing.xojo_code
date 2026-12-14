Function DemoVariant() As Boolean
  Var slot As Variant = 10
  Var sum As Integer = slot.IntegerValue + 5
  slot = "ten"
  Var length As Integer = slot.StringValue.Length
  Return (sum = 15) And (length = 3)
End Function
