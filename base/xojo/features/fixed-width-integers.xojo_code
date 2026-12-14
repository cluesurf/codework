Function FixedWidthSizes() As Integer()
  Var small As Int8 = 127
  Var port As UInt16 = 65535
  Var counter As Int64 = 1000000000000
  Var buf As New MemoryBlock(11)
  buf.Int8Value(0) = small
  buf.UInt16Value(1) = port
  buf.Int64Value(3) = counter
  Return Array(1, 2, 8)
End Function
