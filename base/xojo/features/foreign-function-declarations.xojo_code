Function CallLibcAbs() As Boolean
  Declare Function c_abs Lib "libc.dylib" Alias "abs" (value As Int32) As Int32
  Var positive As Int32 = c_abs(-42)
  Var unchanged As Int32 = c_abs(17)
  Return (positive = 42) And (unchanged = 17)
End Function
