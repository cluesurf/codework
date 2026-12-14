Option Explicit

Public Function PositiveRatio(ByVal numerator As Double, ByVal denominator As Double) As Double
    Debug.Assert denominator > 0
    PositiveRatio = numerator / denominator
End Function
