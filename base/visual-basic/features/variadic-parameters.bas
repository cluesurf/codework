Option Explicit

Public Function SumAll(ParamArray Values() As Variant) As Long
    Dim Item As Variant
    Dim Total As Long
    For Each Item In Values
        Total = Total + CLng(Item)
    Next Item
    SumAll = Total
End Function

Public Sub Main()
    Debug.Print SumAll(1, 2, 3, 4) ' 10
End Sub
