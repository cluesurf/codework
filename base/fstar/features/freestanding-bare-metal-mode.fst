module BareMetal

module HS = FStar.HyperStack
open FStar.HyperStack.ST
module B = LowStar.Buffer
module U32 = FStar.UInt32

// Extract freestanding C with zero libc or heap allocator linkage via KaRaMeL:
// krml -skip-linking -minimal BareMetal.fst
let add_mmio (a b : U32.t)
  : Stack U32.t
      (requires fun _ -> True)
      (ensures fun h0 r h1 ->
        B.modifies B.loc_none h0 h1 /\
        U32.v r == (U32.v a + U32.v b) % pow2 32) =
  U32.add_mod a b
