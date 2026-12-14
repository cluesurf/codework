Option Explicit

Public Function ParsePositive(ByVal Text As String) As Long
    Dim Value As Long
    Value = CLng(Text)
    If Value <= 0 Then Err.Raise vbObjectError + 1, "ParsePositive", "Non-positive input"
    ParsePositive = Value
End Function

Public Function SafeParse(ByVal Text As String) As Long
    On Error GoTo CatchBlock
    SafeParse = ParsePositive(Text)
    Exit Function
CatchBlock:
    SafeParse = 0
End Function
