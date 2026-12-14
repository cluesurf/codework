Option Explicit

Public Sub Main()
    Dim IsReady As Boolean
    Dim HasError As Boolean
    IsReady = True
    HasError = False
    Debug.Print IsReady And Not HasError ' True
    Debug.Print Not IsReady Or HasError  ' False
    ' Non-zero integers coerce to True (-1) in VB6 Boolean expressions
    Debug.Print CBool(1)                 ' True
End Sub
