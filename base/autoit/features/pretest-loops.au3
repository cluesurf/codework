Func Halvings($n)
    Local $steps = 0
    While $n > 1
        $n = Int($n / 2)
        $steps += 1
    WEnd
    Return $steps
EndFunc

ConsoleWrite(Halvings(1) & @CRLF)  ; 0
ConsoleWrite(Halvings(16) & @CRLF) ; 4
