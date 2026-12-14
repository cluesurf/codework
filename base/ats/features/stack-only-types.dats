#include "share/atspre_staload.hats"

// Linear viewtype bound to stack address 'l' cannot escape the caller's stack frame
// or be boxed into a heap object because 'array_v(int, l, 3)' must be returned before exit.
vtypedef byte_cursor (l: addr) = (array_v (int, l, 3) | ptr l, size_t)

fun advance_and_read {l:addr}
  (cursor: byte_cursor (l)): @(byte_cursor (l), int) = let
  val (pf_arr | base_ptr, offset) = cursor
  val next_offset = offset + i2sz 1
  val value = array_get_at_gint (!base_ptr, 1)
in
  @((pf_arr | base_ptr, next_offset), value)
end

implement main0 () = let
  var backing = @[int][3] (1, 2, 3)
  val cursor = (view@ backing | addr@ backing, i2sz 0)
  val @(advanced, second_value) = advance_and_read (cursor)
  val (pf_arr | _, _) = advanced
  prval () = view@ backing := pf_arr
  val () = assertloc (second_value = 2)
in
  println! (second_value)
end
