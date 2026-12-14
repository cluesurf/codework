#include "share/atspre_staload.hats"

// "ext#math_sum_v1" exports the exact unmangled symbol name in the compiled object file.
extern fun compute_total (left: int32, right: int32): int32 = "ext#math_sum_v1"

implement compute_total (left, right) = left + right

implement main0 () = let
  val sum = compute_total (g0i2i (11), g0i2i (9))
  val () = assertloc (sum = g0i2i (20))
in
  println! (sum)
end
