Global $callCounter = 0

Func GetIndex()
    $callCounter += 1
    Return 1
EndFunc

Func BumpSlot(ByRef $counts, $getIndex)
    $counts[$getIndex()] += 5
EndFunc

Local $counts = [10, 20, 30]
BumpSlot($counts, GetIndex)
ConsoleWrite($counts[1] & ", calls=" & $callCounter & @CRLF) ; 25, calls=1
