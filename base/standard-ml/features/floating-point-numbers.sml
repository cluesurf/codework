fun circleArea radius =
  3.141592653589793 * radius * radius

val area = circleArea 2.5
val posInf = 1.0 / 0.0
val nanVal = 0.0 / 0.0

val () =
  print (
    Real.toString area ^ ", " ^
    Real.toString posInf ^ ", " ^
    Bool.toString (Real.isNan nanVal) ^ ", " ^
    Bool.toString (Real.== (nanVal, nanVal)) ^ "\n"
  )
