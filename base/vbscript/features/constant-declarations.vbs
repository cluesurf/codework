Const MAX_RETRIES = 3

Function TotalAttempts(extra)
    TotalAttempts = MAX_RETRIES + extra
End Function

WScript.Echo TotalAttempts(2) ' Prints 5
