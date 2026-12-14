#include "share/atspre_staload.hats"

datatype int_list =
  | Empty of ()
  | Cons of (int, int_list)

fun sum_list (items: int_list): int =
  case+ items of
  | Empty () => 0
  | Cons (head, tail) => head + sum_list (tail)

implement main0 () = let
  val values = Cons (1, Cons (2, Cons (3, Empty ())))
  val total = sum_list (values)
  val empty_total = sum_list (Empty ())
  val () = assertloc (total = 6)
  val () = assertloc (empty_total = 0)
in
  println! (total, ", ", empty_total)
end
