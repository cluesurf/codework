#include "share/atspre_staload.hats"

fun sum_doubled (items: List0 (int)): int =
  case+ items of
  | list_nil () => 0
  | list_cons (head, tail) => let
      val doubled = head * 2
      val rest_sum = sum_doubled (tail)
    in
      doubled + rest_sum
    end

implement main0 () = let
  val numbers = $list{int} (1, 2, 3)
  val total = sum_doubled (numbers)
  val () = assertloc (total = 12)
in
  println! (total)
end
