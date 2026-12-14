Const MAX_RETRIES As Integer = 3

Function TotalAttempts(extra As Integer) As Integer
  Return MAX_RETRIES + extra
End Function

Function CheckAttempts() As Boolean
  Return TotalAttempts(2) = 5
End Function
