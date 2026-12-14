Option Explicit

Public Sub Main()
    Dim A As Variant, B As Variant, Total As Variant
    A = CDec("0.1")
    B = CDec("0.2")
    Total = CDec("19.99") * CDec(3)
    Debug.Print (A + B = CDec("0.3")) ' True
    Debug.Print Total                  ' 59.97
End Sub
