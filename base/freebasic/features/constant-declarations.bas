Const MAX_RETRIES As Integer = 3

Function totalAttempts(ByVal extra As Integer) As Integer
    Return MAX_RETRIES + extra
End Function

Print totalAttempts(2)
