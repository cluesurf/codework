Option Explicit

Public Function ReadAt(ByRef nums() As Long, ByVal index As Long) As Variant
    On Error GoTo OutOfBounds
    ReadAt = nums(index)
    Exit Function
OutOfBounds:
    ReadAt = "index out of bounds"
End Function

Public Sub DemoBounds()
    Dim nums(0 To 2) As Long
    nums(0) = 10: nums(1) = 20: nums(2) = 30
    Debug.Print ReadAt(nums, 2), ReadAt(nums, 5) ' 30, index out of bounds
End Sub
