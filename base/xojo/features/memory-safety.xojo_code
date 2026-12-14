Function SumReadOnly(values() As Integer) As Integer
  Var total As Integer = 0
  For Each item As Integer In values
    total = total + item
  Next
  Return total
End Function

Function SafeSumAndMutate() As Boolean
  // Deterministic ARC manages memory without tracing GC or dangling pointers
  Var numbers() As Integer = Array(2, 4, 6)
  Var before As Integer = SumReadOnly(numbers)
  numbers.Add(8)
  Var after As Integer = SumReadOnly(numbers)
  Return (before = 12) And (after = 20)
End Function
