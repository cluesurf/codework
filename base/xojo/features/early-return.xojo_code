Function FirstEven(nums() As Integer) As Integer
  For Each value As Integer In nums
    If value Mod 2 = 0 Then
      Return value
    End If
  Next
  Return -1
End Function
