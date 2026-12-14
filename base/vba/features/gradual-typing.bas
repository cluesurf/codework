Option Explicit

Public Function LoadRaw(ByVal flag As Boolean) As Variant
    If flag Then LoadRaw = 21 Else LoadRaw = "bad"
End Function

Public Function DoubleCount(ByVal n As Long) As Long
    DoubleCount = n * 2
End Function

Public Sub DemoBoundary()
    Debug.Print DoubleCount(LoadRaw(True))  ' 42
    ' DoubleCount(LoadRaw(False)) raises Run-time error 13 (Type mismatch)
End Sub
