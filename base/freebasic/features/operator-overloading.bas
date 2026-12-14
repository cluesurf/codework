Type Vec2
    As Double x, y
End Type

Operator + (ByRef lhs As Const Vec2, ByRef rhs As Const Vec2) As Vec2
    Return Type<Vec2>(lhs.x + rhs.x, lhs.y + rhs.y)
End Operator

Dim As Vec2 result = Type<Vec2>(1.0, 2.0) + Type<Vec2>(3.0, 4.0)
Print result.x, result.y
