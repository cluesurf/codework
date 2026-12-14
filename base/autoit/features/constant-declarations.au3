Global Const $MAX_RETRIES = 3

Func TotalAttempts($extra)
    Return $MAX_RETRIES + $extra
EndFunc

ConsoleWrite(TotalAttempts(2) & @CRLF) ; Prints 5
