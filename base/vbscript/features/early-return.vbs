Function FirstEven(nums)
    Dim n
    For Each n In nums
        If n Mod 2 = 0 Then
            FirstEven = n
            Exit Function
        End If
    Next
    FirstEven = -1
End Function

WScript.Echo FirstEven(Array(3, 7, 8, 10)) ' 8
WScript.Echo FirstEven(Array(1, 3, 5))     ' -1
