#include "share/atspre_staload.hats"

fun {a:t@ype}
first_or_default (items: List0 (a), fallback: a): a =
  case+ items of
  | list_cons (head, _) => head
  | list_nil () => fallback

implement main0 () = let
  val first_int = first_or_default<int> ($list{int} (10, 20), 0)
  val empty_str = first_or_default<string> (list_nil (), "none")
  val () = assertloc (first_int = 10)
  val () = assertloc (empty_str = "none")
in
  println! (first_int, ", ", empty_str)
end
