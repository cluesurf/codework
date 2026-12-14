#include "share/atspre_staload.hats"
staload "libats/libc/SATS/math.sats"

fun hypotenuse (width: double, height: double): double = let
  fn square (value: double): double = value * value
in
  sqrt (square (width) + square (height))
end

implement main0 () = let
  val first = hypotenuse (3.0, 4.0)
  val second = hypotenuse (5.0, 12.0)
  val () = assertloc (first = 5.0)
  val () = assertloc (second = 13.0)
in
  println! (first, ", ", second)
end
