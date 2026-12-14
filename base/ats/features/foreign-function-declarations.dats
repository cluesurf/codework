#include "share/atspre_staload.hats"

%{^
#include <stdlib.h>
%}

extern fun c_abs (value: int32): int32 = "mac#abs"

implement main0 () = let
  val positive_a = c_abs (g0i2i (~42))
  val positive_b = c_abs (g0i2i (17))
  val () = assertloc (positive_a = g0i2i (42))
  val () = assertloc (positive_b = g0i2i (17))
in
  println! (positive_a, ", ", positive_b)
end
