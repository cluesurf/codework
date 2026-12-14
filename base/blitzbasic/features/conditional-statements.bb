Type LogEntry
    Field label$
End Type

Function RecordSign(n%)
    Local item.LogEntry = New LogEntry
    If n% > 0 Then
        item\label$ = "pos"
    ElseIf n% = 0 Then
        item\label$ = "zero"
    Else
        item\label$ = "neg"
    EndIf
End Function

RecordSign(4) : RecordSign(0) : RecordSign(-2)
