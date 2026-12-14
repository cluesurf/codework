Func CircleArea($radius)
    Return 3.141592653589793 * $radius * $radius
EndFunc

Local $inf = 1.0 / 0.0
Local $nan = 0.0 / 0.0
ConsoleWrite(CircleArea(2.5) & @CRLF)
ConsoleWrite($inf & ", nan!=nan: " & ($nan <> $nan) & @CRLF)
