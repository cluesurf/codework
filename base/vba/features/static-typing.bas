Option Explicit

Public Function LineTotal(ByVal unitPrice As Long, ByVal quantity As Long) As Long
    LineTotal = unitPrice * quantity
End Function

Public Sub DemoLineTotal()
    Dim total As Long
    total = LineTotal(15, 3)
    Debug.Print total ' 45
End Sub
