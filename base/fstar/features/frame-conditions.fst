module FrameConditions

module HS = FStar.HyperStack
open FStar.HyperStack.ST
module B = LowStar.Buffer
open LowStar.BufferOps

let set_x (p : B.buffer int) (v : int)
  : Stack unit
      (requires fun h -> B.live h p /\ B.length p == 1)
      (ensures fun h0 _ h1 ->
        B.modifies (B.loc_buffer p) h0 h1 /\
        B.get h1 p 0 == v) =
  p.(0ul) <- v

let preserve_disjoint (p q : B.buffer int)
  : Stack unit
      (requires fun h ->
        B.live h p /\ B.live h q /\
        B.length p == 1 /\ B.length q == 1 /\
        B.disjoint p q /\ B.get h q 0 == 5)
      (ensures fun h0 _ h1 ->
        B.modifies (B.loc_buffer p) h0 h1 /\
        B.get h1 q 0 == 5) =
  set_x p 9
