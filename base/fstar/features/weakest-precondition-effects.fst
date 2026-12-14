module WeakestPreconditionEffects

open FStar.Heap
open FStar.ST

let inc_ref (r : ref int)
  : ST unit
      (requires fun h -> sel h r >= 0)
      (ensures fun h0 _ h1 ->
        modifies (only r) h0 h1 /\
        sel h1 r == sel h0 r + 1) =
  r := !r + 1

let inc_twice (r : ref int)
  : ST unit
      (requires fun h -> sel h r >= 0)
      (ensures fun h0 _ h1 -> sel h1 r == sel h0 r + 2) =
  inc_ref r;
  inc_ref r
