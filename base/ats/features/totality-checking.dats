#include "share/atspre_staload.hats"

// Termination metric '.<n>.', pure effect ':<>', and exhaustive 'case+' prove totality.
fun {a:t@ype}
length {n:nat} .<n>. (items: list (a, n)):<> int n =
  case+ items of
  | list_nil () => 0
  | list_cons (_, tail) => 1 + length<a> (tail)

implement main0 () = let
  val sample = $list{int} (1, 2, 3)
  val count = length<int> (sample)
  val () = assertloc (count = 3)
in
  println! (count)
end
