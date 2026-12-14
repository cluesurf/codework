Option Explicit

Public Sub DemoBooleans()
    Dim isReady As Boolean
    Dim hasError As Boolean
    isReady = True
    hasError = False
    Debug.Print isReady And Not hasError   ' True
    Debug.Print Not isReady Or hasError    ' False
    If 1 Then Debug.Print "non-zero integer coerces to True"
End Sub
