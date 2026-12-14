Option Explicit

Private Declare PtrSafe Function c_abs Lib "msvcrt" Alias "abs" (ByVal value As Long) As Long

Public Sub DemoFFI()
    Debug.Print c_abs(-42) ' 42
    Debug.Print c_abs(17)  ' 17
End Sub
