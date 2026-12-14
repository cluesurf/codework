#include "share/atspre_staload.hats"

datatype fixed_vec (a: t@ype, n: int) =
  | FNil (a, 0) of ()
  | {n:nat} FCons (a, n + 1) of (a, fixed_vec (a, n))

fun {a:t@ype}
vec_length {n:nat} .<n>. (vector: fixed_vec (a, n)): int (n) =
  case+ vector of
  | FNil () => 0
  | FCons (_, tail) => 1 + vec_length<a> (tail)

fun {a:t@ype}
safe_head {n:pos} (vector: fixed_vec (a, n)): a =
  case+ vector of
  | FCons (head, _) => head

implement main0 () = let
  val sample = FCons (1, FCons (2, FCons (3, FNil ())))
  val length = vec_length<int> (sample)
  val first = safe_head<int> (sample)
  val () = assertloc (length = 3 && first = 1)
in
  println! ("len=", length, ", head=", first)
end
