#include "share/atspre_staload.hats"

fun str_concat (left: string, right: string): string =
  strptr2string (string0_append (left, right))

fun describe_int (value: int): string =
  str_concat ("int: ", strptr2string (g0int2string (value)))

fun describe_string (value: string): string =
  str_concat ("text: ", value)

fun describe_pair (first: int, second: int): string =
  str_concat ("pair: ", strptr2string (g0int2string (first + second)))

symintr describe
overload describe with describe_int
overload describe with describe_string
overload describe with describe_pair

implement main0 () = let
  val first = describe (42)
  val second = describe ("hi")
  val third = describe (3, 4)
  val () = assertloc (first = "int: 42")
  val () = assertloc (second = "text: hi")
  val () = assertloc (third = "pair: 7")
in
  println! (first, " | ", second, " | ", third)
end
