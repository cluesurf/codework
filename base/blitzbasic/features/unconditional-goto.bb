Function Process%(ok1%, ok2%)
    Local cleaned% = False
    If Not ok1% Then Goto cleanup
    If Not ok2% Then Goto cleanup
    Print "both steps succeeded"
.cleanup
    cleaned% = True
    Return cleaned%
End Function

Print Process%(True, False)
