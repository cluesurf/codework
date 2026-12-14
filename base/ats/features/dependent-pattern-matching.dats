#include "share/atspre_staload.hats"

datatype vec (a: t@ype, n: int) =
  | VNil (a, 0) of ()
  | {n:nat} VCons (a, n + 1) of (a, vec (a, n))

// Because n > 0 (n: pos), the static solver proves VNil is unreachable
// and accepts this case+ match as exhaustive with only VCons.
fun {a:t@ype}
safe_head {n:pos} (vector: vec (a, n)): a =
  case+ vector of
  | VCons (head, _) => head

implement main0 () = let
  val single = VCons (10, VNil ())
  val first = safe_head<int> (single)
  // Calling safe_head<int> (VNil ()) fails at compile time (0 is not pos).
  val () = assertloc (first = 10)
in
  println! (first)
end
