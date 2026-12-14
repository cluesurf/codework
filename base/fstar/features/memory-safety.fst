module MemorySafety

module HS = FStar.HyperStack
open FStar.HyperStack.ST
module B = LowStar.Buffer
module U32 = FStar.UInt32
open LowStar.BufferOps

let sum_slice (slice : B.buffer U32.t)
  : Stack U32.t
      (requires fun h -> B.live h slice /\ B.length slice == 3)
      (ensures fun h0 _ h1 -> B.modifies B.loc_none h0 h1) =
  U32.(slice.(0ul) +%^ slice.(1ul) +%^ slice.(2ul))

let borrow_then_mutate ()
  : Stack (U32.t & U32.t)
      (requires fun _ -> True)
      (ensures fun h0 _ h1 -> B.modifies B.loc_none h0 h1) =
  push_frame ();
  let data = B.alloca_of_list [2ul; 4ul; 6ul; 0ul] in
  let total = sum_slice (B.sub data 0ul 3ul) in
  data.(3ul) <- 8ul;
  let len = 4ul in
  pop_frame ();
  (total, len)
