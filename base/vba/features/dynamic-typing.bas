Option Explicit

Public Sub DemoDynamic()
    Dim slot As Variant
    slot = 10
    Debug.Print slot + 5    ' 15
    slot = "ten"
    Debug.Print Len(slot)   ' 3
End Sub
