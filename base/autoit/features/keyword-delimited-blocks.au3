Func ClassifySign($n)
    If $n > 0 Then
        Return "positive"
    ElseIf $n < 0 Then
        Return "negative"
    Else
        Return "zero"
    EndIf
EndFunc

ConsoleWrite(ClassifySign(7) & @CRLF)
ConsoleWrite(ClassifySign(-3) & @CRLF)
ConsoleWrite(ClassifySign(0) & @CRLF)
