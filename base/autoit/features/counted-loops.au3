Local $total = 0
For $i = 1 To 5 Step 1
    $total += $i * $i
Next
ConsoleWrite($total & @CRLF) ; Prints 55
