#include "share/atspre_staload.hats"

exception ParseError of ()

fun parse_strict (text: string): int =
  if text = "42" then 42
  else $raise (ParseError ())

fun parse_or_default (text: string, fallback: int): int =
  try
    parse_strict (text)
  with
    | ~ParseError () => fallback

implement main0 () = let
  val parsed = parse_or_default ("42", 0)
  val defaulted = parse_or_default ("bad", 0)
  val () = assertloc (parsed = 42)
  val () = assertloc (defaulted = 0)
in
  println! (parsed, ", ", defaulted)
end
