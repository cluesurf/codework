Option Explicit

Public Function SumAll(ParamArray values() As Variant) As Long
    Dim item As Variant
    Dim total As Long
    For Each item In values
        total = total + CLng(item)
    Next item
    SumAll = total
End Function

Public Sub DemoSumAll()
    Debug.Print SumAll(1, 2, 3, 4) ' 10
End Sub
