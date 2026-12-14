Local $leftAssoc = 2 ^ 3 ^ 2     ; AutoIt ^ is left-associative: 64
Local $rightGrouped = 2 ^ (3 ^ 2) ; 512
Local $negPower = -2 ^ 2         ; -(2 ^ 2) = -4
ConsoleWrite($leftAssoc & ", " & $rightGrouped & ", " & $negPower & @CRLF)
