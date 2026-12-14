#include "share/atspre_staload.hats"

datatype vec (a: t@ype, n: int) =
  | VNil (a, 0) of ()
  | {n:nat} VCons (a, n + 1) of (a, vec (a, n))

// Dependent sigma type bundles runtime length k with a vector of exact static length k.
fun filter_pos {n:nat} .<n>.
  (items: vec (int, n)): [k:nat | k <= n] @(int k, vec (int, k)) =
  case+ items of
  | VNil () => @(0, VNil ())
  | VCons (head, tail) => let
      val @(count, kept) = filter_pos (tail)
    in
      if head > 0 then @(count + 1, VCons (head, kept))
      else @(count, kept)
    end

implement main0 () = let
  val mixed = VCons (~1, VCons (4, VCons (0, VCons (7, VNil ()))))
  val @(pos_count, pos_vec) = filter_pos (mixed)
  val @(empty_count, _) = filter_pos (VCons (~3, VNil ()))
  val () = assertloc (pos_count = 2 && empty_count = 0)
  val () = case+ pos_vec of
    | VCons (a, VCons (b, VNil ())) => assertloc (a = 4 && b = 7)
    | _ => assertloc (false)
in
  println! ("kept ", pos_count, " and ", empty_count)
end
