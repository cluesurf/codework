#include "share/atspre_staload.hats"

%{^
static inline int
add_fast_c (int left, int right) {
  return left + right;
}
%}

extern fun add_fast (left: int, right: int): int = "mac#add_fast_c"

implement main0 () = let
  val first_sum = add_fast (7, 5)
  val second_sum = add_fast (~3, 9)
  val () = assertloc (first_sum = 12)
  val () = assertloc (second_sum = 6)
in
  println! (first_sum, ", ", second_sum)
end
