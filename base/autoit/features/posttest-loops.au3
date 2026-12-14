Func CountDigits($n)
    Local $digits = 0
    Do
        $n = Int($n / 10)
        $digits += 1
    Until $n = 0
    Return $digits
EndFunc

ConsoleWrite(CountDigits(0) & @CRLF)   ; 1
ConsoleWrite(CountDigits(345) & @CRLF) ; 3
