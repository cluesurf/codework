Local $words = ["ant", "bear", "cat"]
Local $total = 0
For $word In $words
    $total += StringLen($word)
Next
ConsoleWrite($total & @CRLF) ; Prints 10
