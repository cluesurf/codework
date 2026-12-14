#include "share/atspre_staload.hats"

datatype node = Node of (string, List0 (int))

fun eq_int_list (left: List0 (int), right: List0 (int)): bool =
  case+ (left, right) of
  | (list_nil (), list_nil ()) => true
  | (list_cons (x, xs), list_cons (y, ys)) =>
      if x = y then eq_int_list (xs, ys) else false
  | (_, _) => false

fun eq_node (left: node, right: node): bool = let
  val Node (name_a, items_a) = left
  val Node (name_b, items_b) = right
in
  (name_a = name_b) && eq_int_list (items_a, items_b)
end

overload = with eq_node

implement main0 () = let
  val first = Node ("a", $list{int} (1, 2))
  val second = Node ("a", $list{int} (1, 2))
  val third = Node ("a", $list{int} (1, 3))
  val () = assertloc (first = second)
  val () = assertloc (not (first = third))
in
  println! (first = second, ", ", first = third)
end
