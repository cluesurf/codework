#include "share/atspre_staload.hats"

fun find_city (code: string): Option (string) =
  if code = "BKY" then Some ("Berkeley")
  else None ()

fun city_or_unknown (code: string): string =
  case+ find_city (code) of
  | Some (city) => city
  | None () => "unknown"

implement main0 () = let
  val found = city_or_unknown ("BKY")
  val missing = city_or_unknown ("ZZZ")
  val () = assertloc (found = "Berkeley")
  val () = assertloc (missing = "unknown")
in
  println! (found, ", ", missing)
end
