#include "share/atspre_staload.hats"

fun sum_view {l:addr}{n:nat}
  (pf: !array_v (int, l, n) | base_ptr: ptr l, count: size_t n): int = let
  fun loop {i:nat | i <= n} .<n - i>.
    (pf: !array_v (int, l, n) | index: size_t i, acc: int): int =
    if index >= count then acc
    else loop (pf | index + i2sz 1, acc + array_get_at_guint (!base_ptr, index))
in
  loop (pf | i2sz 0, 0)
end

implement main0 () = let
  var data = @[int][5] (10, 20, 30, 40, 50)
  val base_ptr = addr@ data
  val middle_ptr = ptr_add<int> (base_ptr, i2sz 1)
  prval (pf_head, pf_rest) = array_v_split {int}{..}{5}{1} (view@ data)
  prval (pf_mid, pf_tail) = array_v_split {int}{..}{4}{3} (pf_rest)
  val total = sum_view (pf_mid | middle_ptr, i2sz 3)
  val same_addr = (middle_ptr = ptr_add<int> (base_ptr, i2sz 1))
  prval pf_rest = array_v_unsplit (pf_mid, pf_tail)
  prval () = view@ data := array_v_unsplit (pf_head, pf_rest)
  val () = assertloc (total = 90 && same_addr)
in
  println! ("sum=", total, ", same_addr=", same_addr)
end
