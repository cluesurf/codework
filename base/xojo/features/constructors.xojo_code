Class Rectangle
  Property Width As Integer
  Property Height As Integer
  Property Area As Integer

  Sub Constructor(width As Integer, height As Integer)
    If width <= 0 Or height <= 0 Then
      Raise New InvalidArgumentException
    End If
    Self.Width = width
    Self.Height = height
    Self.Area = width * height
  End Sub
End Class

Function TestRect() As Integer
  Var rect As New Rectangle(3, 6)
  Return rect.Area
End Function
