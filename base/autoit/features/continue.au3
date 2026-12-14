Local $items = [3, -1, 4, -2, 5]
Local $total = 0
For $item In $items
    If $item < 0 Then ContinueLoop
    $total += $item
Next
ConsoleWrite($total & @CRLF) ; Prints 12
