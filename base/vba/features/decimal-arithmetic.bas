Option Explicit

Public Sub DemoDecimal()
    Dim sumVal As Variant
    Dim price As Variant
    sumVal = CDec("0.1") + CDec("0.2")
    price = CDec("19.99") * 3
    Debug.Print (sumVal = CDec("0.3")) ' True
    Debug.Print price                  ' 59.97
End Sub
