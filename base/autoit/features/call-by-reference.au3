Func SwapValues(ByRef $left, ByRef $right)
    Local $temp = $left
    $left = $right
    $right = $temp
EndFunc

Local $alpha = 10, $beta = 25
SwapValues($alpha, $beta)
ConsoleWrite($alpha & ", " & $beta & @CRLF) ; 25, 10
