#include "share/atspre_staload.hats"

implement main0 () = let
  val (pf_arr, pf_gc | heap_ptr) = array_ptr_alloc<int> (i2sz 4)
  implement array_initize$init<int> (index, slot) =
    slot := (sz2i (index) + 1) * 5
  val () = array_initize<int> (!heap_ptr, i2sz 4)
  val total =
    array_get_at_gint (!heap_ptr, 0) + array_get_at_gint (!heap_ptr, 1) +
    array_get_at_gint (!heap_ptr, 2) + array_get_at_gint (!heap_ptr, 3)
  // Linear proof obligation requires freeing heap_ptr explicitly before exit.
  val () = array_ptr_free (pf_arr, pf_gc | heap_ptr)
  var raw_slot: ptr = the_null_ptr
  val () = assertloc (total = 50 && iseqz (raw_slot))
in
  println! (total)
end
