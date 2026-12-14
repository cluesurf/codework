Option Explicit

Public Sub Main()
    ' Currency is a 64-bit scaled integer with fixed 0.0001 precision
    Dim First As Currency
    Dim Second As Currency
    Dim Unit As Currency
    First = 12.5@
    Second = 3.75@
    Unit = 10@
    Debug.Print First + Second ' 16.25
    Debug.Print Unit * 2       ' 20
End Sub
