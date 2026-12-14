#include "share/atspre_staload.hats"

datatype vec (a: t@ype, n: int) =
  | VNil (a, 0) of ()
  | {n:nat} VCons (a, n + 1) of (a, vec (a, n))

fun {a:t@ype}
head {n:nat} (items: vec (a, n + 1)): a = let
  val VCons (first, _) = items
in
  first
end

implement main0 () = let
  val numbers = VCons (10, VCons (20, VNil ()))
  val first = head<int> (numbers)
  // Calling head<int> (VNil ()) is rejected statically because 0 != n + 1.
  val () = assertloc (first = 10)
in
  println! (first)
end
