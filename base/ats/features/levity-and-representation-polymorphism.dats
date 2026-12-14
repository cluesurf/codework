#include "share/atspre_staload.hats"

// Sort 't@ype' abstracts over both boxed pointer-sized types ('type', such as
// string) and unboxed flat types ('t@ype', such as 64-bit llint).
fun {a:t@ype}
pick_first (first: a, second: a): a = first

implement main0 () = let
  val boxed = pick_first<string> ("left", "right")
  val unboxed = pick_first<llint> (10LL, 20LL)
  val () = assertloc (boxed = "left")
  val () = assertloc (unboxed = 10LL)
in
  println! (boxed, ", ", unboxed)
end
