#include "share/atspre_staload.hats"
staload UN = "prelude/SATS/unsafe.sats"

implement main0 () = let
  var values = @[int][4] (10, 20, 30, 40)
  val base_ptr = addr@ values
  val ptr_two = ptr0_add_gint<int> (base_ptr, 2)
  val ptr_three = ptr0_add_gint<int> (base_ptr, 3)
  val value_at_two = $UN.ptr0_get<int> (ptr_two)
  val element_diff = ptr0_diff<int> (ptr_three, base_ptr)
  val () = assertloc (value_at_two = 30)
  val () = assertloc (element_diff = i2ssz 3)
in
  println! (value_at_two, ", ", element_diff)
end
