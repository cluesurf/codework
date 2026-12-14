Function VerifyRadixLiterals() As Boolean
  Var fromBinary As Integer = &b101010
  Var fromOctal As Integer = &o52
  Var fromHex As Integer = &h2A
  Return (fromBinary = 42) And (fromOctal = 42) And (fromHex = 42)
End Function
