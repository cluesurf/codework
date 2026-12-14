Option Explicit

Public Function Process(ByVal ok1 As Boolean, ByVal ok2 As Boolean) As String
    Dim status As String
    If Not ok1 Then GoTo Cleanup
    If Not ok2 Then GoTo Cleanup
    status = "completed"
Cleanup:
    If status = "" Then status = "cleaned"
    Process = status
End Function
