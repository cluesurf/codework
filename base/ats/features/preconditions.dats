#include "share/atspre_staload.hats"

fun safe_div {a:int}{b:int | b != 0} (numerator: int a, denominator: int b): int =
  numerator / denominator

fun guarded_div {a,b:int} (numerator: int a, denominator: int b): int =
  if denominator != 0 then safe_div (numerator, denominator) else 0

implement main0 () = let
  val valid = guarded_div (10, 2)
  val guarded = guarded_div (10, 0)
  // Unguarded safe_div (10, 0) fails static precondition solving at compile time.
  val () = assertloc (valid = 5 && guarded = 0)
in
  println! (valid, ", ", guarded)
end
