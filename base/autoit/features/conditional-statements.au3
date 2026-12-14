Func RecordSign($n, ByRef $log)
    If $n > 0 Then
        $log &= "pos "
    ElseIf $n = 0 Then
        $log &= "zero "
    Else
        $log &= "neg "
    EndIf
EndFunc

Local $log = ""
RecordSign(4, $log)
RecordSign(0, $log)
RecordSign(-2, $log)
ConsoleWrite(StringStripWS($log, 2) & @CRLF)
