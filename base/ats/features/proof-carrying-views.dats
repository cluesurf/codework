#include "share/atspre_staload.hats"

fun swap_ptr {l1,l2:addr}
  (pf1: int @ l1, pf2: int @ l2 | first_ptr: ptr l1, second_ptr: ptr l2)
  : (int @ l1, int @ l2 | void) = let
  val first_value = ptr_get<int> (pf1 | first_ptr)
  val second_value = ptr_get<int> (pf2 | second_ptr)
  val () = ptr_set<int> (pf1 | first_ptr, second_value)
  val () = ptr_set<int> (pf2 | second_ptr, first_value)
in
  (pf1, pf2 | ())
end

implement main0 () = let
  var alpha: int = 3
  var beta: int = 9
  val (pf1, pf2 | ()) = swap_ptr (view@ alpha, view@ beta | addr@ alpha, addr@ beta)
  prval () = view@ alpha := pf1
  prval () = view@ beta := pf2
  val () = assertloc (alpha = 9 && beta = 3)
in
  println! (alpha, ", ", beta)
end
