Function ReadAt(nums, index)
    On Error Resume Next
    Dim value
    value = nums(index)
    If Err.Number = 9 Then
        ReadAt = "Index out of bounds"
        Err.Clear
    Else
        ReadAt = value
    End If
End Function

Dim nums
nums = Array(10, 20, 30)
WScript.Echo ReadAt(nums, 2) ' 30
WScript.Echo ReadAt(nums, 5) ' Index out of bounds
