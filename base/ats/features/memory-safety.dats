#include "share/atspre_staload.hats"

// Borrow linear list immutably ('!list_vt') without consuming or copying it.
fun sum_slice {n:nat} .<n>. (items: !list_vt (int, n)): int =
  case+ items of
  | list_vt_nil () => 0
  | list_vt_cons (head, tail) => head + sum_slice (tail)

implement main0 () = let
  val owned = $list_vt{int} (2, 4, 6)
  val total = sum_slice (owned)
  // After the immutable borrow ends, mutate ownership by extending and then free with zero GC.
  val extended = list_vt_extend (owned, 8)
  val final_length = list_vt_length (extended)
  val () = list_vt_free (extended)
  val () = assertloc (total = 12 && final_length = 4)
in
  println! ("sum=", total, ", len=", final_length)
end
