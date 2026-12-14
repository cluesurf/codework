#include "share/atspre_staload.hats"

// Recursive long-form macro specializes on compile-time constant exponent,
// unrolling power_cube (base) into base * (base * (base * 1)) at compile time.
macrodef
rec
power_unroll (base, exponent) =
  if exponent > 0 then
    `( ,(base) * ,(power_unroll (base, exponent - 1)) )
  else
    `( 1 )

fun power_cube (base: int): int = ,(power_unroll (`(base), 3))
fun power_fifth (base: int): int = ,(power_unroll (`(base), 5))

implement main0 () = let
  val cubed = power_cube (4)
  val fifth = power_fifth (2)
  val () = assertloc (cubed = 64)
  val () = assertloc (fifth = 32)
in
  println! (cubed, ", ", fifth)
end
