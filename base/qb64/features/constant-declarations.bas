Option _Explicit

Const MAX_RETRIES = 3

Print TotalAttempts&(2)
End

Function TotalAttempts& (extra As Long)
    TotalAttempts& = MAX_RETRIES + extra
End Function
