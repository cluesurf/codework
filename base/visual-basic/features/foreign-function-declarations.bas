Option Explicit

Private Declare Function CAbs Lib "msvcrt.dll" Alias "abs" (ByVal Value As Long) As Long

Public Sub Main()
    Debug.Print CAbs(-42) ' 42
    Debug.Print CAbs(17)  ' 17
End Sub
