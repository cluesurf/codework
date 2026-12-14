Option _Explicit

Dim nums(0 To 3) As Long
nums(0) = 3: nums(1) = 7: nums(2) = 8: nums(3) = 12
Print FirstEven&(nums())
End

Function FirstEven& (nums() As Long)
    Dim i As Long
    For i = LBound(nums) To UBound(nums)
        If nums(i) Mod 2 = 0 Then
            FirstEven& = nums(i)
            Exit Function
        End If
    Next i
    FirstEven& = -1
End Function
