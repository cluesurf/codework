module ZeroCopySlicesAndSpans

module HS = FStar.HyperStack
open FStar.HyperStack.ST
module B = LowStar.Buffer
module U32 = FStar.UInt32
open LowStar.BufferOps

let sum_middle_slice ()
  : Stack U32.t
      (requires fun _ -> True)
      (ensures fun h0 _ h1 -> B.modifies B.loc_none h0 h1) =
  push_frame ();
  let data = B.alloca_of_list [10ul; 20ul; 30ul; 40ul; 50ul] in
  let middle = B.sub data 1ul 3ul in
  let h = get () in
  assert (B.get h middle 0 == B.get h data 1);
  let total = U32.(middle.(0ul) +%^ middle.(1ul) +%^ middle.(2ul)) in
  pop_frame ();
  total
