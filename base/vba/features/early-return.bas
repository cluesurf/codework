Option Explicit

Public Function FirstEven(ByRef nums() As Long) As Long
    Dim i As Long
    For i = LBound(nums) To UBound(nums)
        If nums(i) Mod 2 = 0 Then
            FirstEven = nums(i)
            Exit Function
        End If
    Next i
    FirstEven = -1
End Function
