#include "share/atspre_staload.hats"

implement main0 () = let
  val greeting = "Hello, \"world\"\n"
  val length = string_length (greeting)
  val () = assertloc (length = i2sz 15)
  val () = assertloc (string_get_at (greeting, i2sz 14) = '\n')
in
  print! (greeting)
end
