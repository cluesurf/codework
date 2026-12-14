Func PickLabel($flag)
    If $flag Then
        Local $label = "active"
    Else
        $label = "idle"
    EndIf
    Return $label
EndFunc

ConsoleWrite(PickLabel(True) & @CRLF)
