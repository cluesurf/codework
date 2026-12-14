Option Explicit

Public Function ReadAt(ByRef Nums() As Long, ByVal Index As Long) As Long
    ReadAt = Nums(Index)
End Function

Public Sub Main()
    Dim Nums(0 To 2) As Long
    Nums(0) = 10: Nums(1) = 20: Nums(2) = 30
    Debug.Print ReadAt(Nums, 2) ' 30
    On Error Resume Next
    Debug.Print ReadAt(Nums, 5) ' Runtime error 9 (Subscript out of range)
    Debug.Print "Bounds Err:", Err.Number
End Sub
