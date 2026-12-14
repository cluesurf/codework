Option Explicit

Public Sub RecordSign(ByVal N As Long, ByVal Log As Collection)
    If N > 0 Then
        Log.Add "pos"
    ElseIf N = 0 Then
        Log.Add "zero"
    Else
        Log.Add "neg"
    End If
End Sub

Public Sub Main()
    Dim Log As New Collection
    RecordSign 4, Log
    RecordSign 0, Log
    RecordSign -2, Log
    Debug.Print Log(1), Log(2), Log(3)
End Sub
