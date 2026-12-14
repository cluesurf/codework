; AutoIt uses $ for all variables and @ for built-in macros
Local $count = 2
Local $scores = [10, 20]
Local $meta[]
$meta["active"] = 1
ConsoleWrite(($count + UBound($scores)) & @CRLF) ; Prints 4
