#include "share/atspre_staload.hats"

extern fun {a:t@ype} add_pair (left: a, right: a): a

implement add_pair<int32> (left, right) = left + right
implement add_pair<double> (left, right) = left + right

implement main0 () = let
  val int_sum = add_pair<int32> (g0i2i (4), g0i2i (7))
  val float_sum = add_pair<double> (1.5, 3.0)
  val () = assertloc (int_sum = g0i2i (11))
  val () = assertloc (float_sum = 4.5)
  val () = assertloc (sizeof<int32> = i2sz 4)
  val () = assertloc (sizeof<double> = i2sz 8)
in
  println! (int_sum, ", ", float_sum)
end
