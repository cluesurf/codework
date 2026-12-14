#include "share/atspre_staload.hats"

%{^
#include <math.h>
%}

// "mac#hypot" emits a direct C call to hypot with zero marshaling or allocation.
extern fun c_hypot (first: double, second: double): double = "mac#hypot"

implement main0 () = let
  val first = c_hypot (3.0, 4.0)
  val second = c_hypot (5.0, 12.0)
  val () = assertloc (first = 5.0)
  val () = assertloc (second = 13.0)
in
  println! (first, ", ", second)
end
