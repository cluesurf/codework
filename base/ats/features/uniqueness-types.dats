#include "share/atspre_staload.hats"

// Linear 'arrayptr' enforces unique ownership so in-place writes stay safe without copying.
fun update_slot {l:addr}{n:nat}{i:nat | i < n}
  (items: arrayptr (int, l, n), index: size_t i, value: int): arrayptr (int, l, n) = let
  val () = items[index] := value
in
  items
end

implement main0 () = let
  val initial = arrayptr_make_list<int> (3, $list{int} (10, 20, 30))
  val updated = update_slot (initial, i2sz 1, 99)
  // Reusing 'initial' after update_slot consumes it fails linear type checking.
  val () = assertloc (updated[0] = 10 && updated[1] = 99 && updated[2] = 30)
  val () = arrayptr_free (updated)
in
  println! ("updated slot 1 to 99")
end
