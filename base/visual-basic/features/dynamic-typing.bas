Option Explicit

Public Sub Main()
    Dim Slot As Variant
    Slot = 10
    Debug.Print Slot + 5  ' 15
    Slot = "ten"
    Debug.Print Len(Slot) ' 3
End Sub
