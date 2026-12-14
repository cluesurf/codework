Option Explicit

Public Function LineTotal(ByVal UnitPrice As Long, ByVal Quantity As Long) As Long
    LineTotal = UnitPrice * Quantity
End Function

Public Sub Main()
    Dim Total As Long
    Total = LineTotal(15, 3)
    Debug.Print Total ' 45
End Sub
