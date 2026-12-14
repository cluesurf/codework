#include "share/atspre_staload.hats"

fun sum_squares (start_value: int, end_value: int): int = let
  var total: int = 0
  var index: int = start_value
  val () =
    for (index := start_value; index <= end_value; index := index + 1)
      total := total + index * index
in
  total
end

implement main0 () = let
  val up_to_five = sum_squares (1, 5)
  val up_to_three = sum_squares (1, 3)
  val () = assertloc (up_to_five = 55)
  val () = assertloc (up_to_three = 14)
in
  println! (up_to_five, ", ", up_to_three)
end
