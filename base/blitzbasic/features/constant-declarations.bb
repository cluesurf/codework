Const MAX_RETRIES = 3

Function TotalAttempts%(extra%)
    Return MAX_RETRIES + extra%
End Function

Print TotalAttempts%(2) ; 5
