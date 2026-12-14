Class Vec2
  Property X As Integer
  Property Y As Integer

  Sub Constructor(x As Integer, y As Integer)
    Self.X = x
    Self.Y = y
  End Sub

  Function Operator_Add(other As Vec2) As Vec2
    Return New Vec2(Self.X + other.X, Self.Y + other.Y)
  End Function
End Class

Function TestVecAdd() As Boolean
  Var sum As Vec2 = New Vec2(1, 2) + New Vec2(3, 4)
  Return (sum.X = 4) And (sum.Y = 6)
End Function
