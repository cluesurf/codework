Option _Explicit

Dim nums(0 To 2) As Long
nums(0) = 10: nums(1) = 20: nums(2) = 30
Print ReadAt&(nums(), 2)
Print ReadAt&(nums(), 5)
End

Function ReadAt& (nums() As Long, idx As Long)
    On Error GoTo OutOfBounds
    ReadAt& = nums(idx)
    Exit Function
OutOfBounds:
    Print "Bounds error"; Err
    ReadAt& = -1
    Resume Next
End Function
