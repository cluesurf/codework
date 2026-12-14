Option Explicit

Public Function Process(ByVal Ok1 As Boolean, ByVal Ok2 As Boolean) As String
    Dim Status As String
    Status = "failed"
    If Not Ok1 Then GoTo Cleanup
    If Not Ok2 Then GoTo Cleanup
    Status = "ok"
Cleanup:
    Process = Status & ":cleaned"
End Function

Public Sub Main()
    Debug.Print Process(True, False) ' failed:cleaned
    Debug.Print Process(True, True)  ' ok:cleaned
End Sub
