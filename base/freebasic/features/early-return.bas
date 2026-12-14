Function first_even(nums() As Integer) As Integer
    For i As Integer = LBound(nums) To UBound(nums)
        If (nums(i) Mod 2) = 0 Then
            Return nums(i)
        End If
    Next i
    Return -1
End Function

Dim As Integer values(0 To 3) = {3, 7, 8, 12}
Print first_even(values())
