Class UserBadge
  Property Nickname As String
End Class

Function DisplayName(badge As UserBadge) As String
  If badge Is Nil Then
    Return "guest"
  End If
  Return badge.Nickname
End Function

Function CheckNull() As String
  Var nickname As UserBadge = Nil
  Return DisplayName(nickname)
End Function
