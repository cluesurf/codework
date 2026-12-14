Function CircleArea(radius As Double) As Double
  Return 3.141592653589793 * radius * radius
End Function

Function CheckIeee754() As Boolean
  Var area As Double = CircleArea(2.5)
  Var zero As Double = 0.0
  Var infValue As Double = 1.0 / zero
  Var nanValue As Double = zero / zero
  Return (area > 19.63) And (infValue > 1.0e300) And (nanValue <> nanValue)
End Function
