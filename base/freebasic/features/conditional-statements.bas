Sub record_sign(ByVal n As Integer, ByRef entries As String)
    If n > 0 Then
        entries &= "pos "
    ElseIf n = 0 Then
        entries &= "zero "
    Else
        entries &= "neg "
    End If
End Sub

Dim As String entries = ""
record_sign(5, entries)
record_sign(0, entries)
record_sign(-2, entries)
Print entries
