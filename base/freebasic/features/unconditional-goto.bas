Function process(ByVal ok1 As Boolean, ByVal ok2 As Boolean) As String
    Dim As String status = "ok"
    If Not ok1 Then status = "fail1": GoTo cleanup
    If Not ok2 Then status = "fail2": GoTo cleanup
    status = "done"
cleanup:
    Return status & ":cleaned"
End Function

Print process(True, False), process(True, True)
