Option Explicit

Public Const MAX_RETRIES As Long = 3

Public Function TotalAttempts(ByVal extra As Long) As Long
    TotalAttempts = MAX_RETRIES + extra
End Function
