Func AddOne($x)
    Return $x + 1
EndFunc

Func Square($x)
    Return $x * $x
EndFunc

Local $ops = [AddOne, Square]
Local $value = 3
For $fn In $ops
    $value = $fn($value)
Next
ConsoleWrite($value & @CRLF) ; Prints 16
