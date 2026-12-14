Option _Explicit

Print ProcessSteps$(-1, 0)
Print ProcessSteps$(-1, -1)
End

Function ProcessSteps$ (ok1 As Integer, ok2 As Integer)
    Dim status As String
    status = "step1"
    If ok1 = 0 Then GoTo Cleanup
    status = status + "->step2"
    If ok2 = 0 Then GoTo Cleanup
    status = status + "->done"
Cleanup:
    ProcessSteps$ = status + "->cleaned"
End Function
