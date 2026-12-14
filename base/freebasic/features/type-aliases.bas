Type FloatPair
    As Double first, second
End Type

Type Point2D As FloatPair

Function manhattan(ByRef p As Point2D) As Double
    Return Abs(p.first) + Abs(p.second)
End Function

Dim As FloatPair originOffset = Type(3.0, 4.0)
Print manhattan(originOffset)
