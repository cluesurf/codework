#include "share/atspre_staload.hats"

exception NonPositive of (int)

fun parse_positive (text: string): int = let
  val number = g0string2int (text)
in
  if number > 0 then number
  else $raise (NonPositive (number))
end

fun safe_positive (text: string): int =
  try
    parse_positive (text)
  with
    | ~NonPositive (_) => 0

implement main0 () = let
  val valid = safe_positive ("12")
  val invalid = safe_positive ("-4")
  val () = assertloc (valid = 12)
  val () = assertloc (invalid = 0)
in
  println! (valid, ", ", invalid)
end
