Function ReadAt(nums() As Integer, index As Integer) As Integer
  Return nums(index)
End Function

Function VerifyBounds() As Boolean
  Var nums() As Integer = Array(10, 20, 30)
  Var valid As Integer = ReadAt(nums, 2)
  Try
    Var invalid As Integer = ReadAt(nums, 5)
    Return False
  Catch err As OutOfBoundsException
    Return valid = 30
  End Try
End Function
