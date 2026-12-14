Option _Explicit

Dim Shared parseErr As Integer
Print ParsePositiveOrZero&("-4")
Print ParsePositiveOrZero&("12")
End

Function ParsePositiveOrZero& (text As String)
    Dim value As Long
    parseErr = 0
    On Error GoTo CatchErr
    value = Val(text)
    If value <= 0 Then Error 5
    ParsePositiveOrZero& = value
    Exit Function
CatchErr:
    parseErr = Err
    ParsePositiveOrZero& = 0
    Resume Next
End Function
