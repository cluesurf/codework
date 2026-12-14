Function LineTotal(unitPrice As Integer, quantity As Integer) As Integer
  Return unitPrice * quantity
End Function

Function CheckStaticTyping() As Integer
  // Passing a String instead of Integer fails at compile time
  Return LineTotal(15, 3)
End Function
