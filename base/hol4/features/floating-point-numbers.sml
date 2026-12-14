(* Standard ML Basis Real provides IEEE-754 doubles; HOL4 binary_ieeeTheory
   formalizes IEEE-754 arithmetic inside the proof logic. *)
val pi : real = 3.141592653589793

fun circleArea (radius : real) : real =
  pi * radius * radius

val area = circleArea 2.5
val inf = 1.0 / 0.0
val nanVal = 0.0 / 0.0

val checked =
  Real.abs (area - 19.634954084936208) < 1e~9
  andalso not (Real.isFinite inf)
  andalso Real.isNan nanVal
