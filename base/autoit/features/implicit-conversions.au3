Func WalkDistance($meters)
    ; AutoIt implicitly converts numeric arguments to strings with &
    Return $meters & "m"
EndFunc

ConsoleWrite(WalkDistance(5) & @CRLF) ; Prints 5m
