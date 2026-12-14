Option Explicit

Public Function LoadRaw(ByVal Flag As Boolean) As Variant
    If Flag Then LoadRaw = 21 Else LoadRaw = "bad"
End Function

Public Function DoubleCount(ByVal N As Long) As Long
    DoubleCount = N * 2
End Function

Public Sub Main()
    Debug.Print DoubleCount(LoadRaw(True)) ' 42
    On Error Resume Next
    Debug.Print DoubleCount(LoadRaw(False)) ' Runtime error 13 (Type mismatch)
    Debug.Print "Boundary error: " & Err.Number
End Sub
