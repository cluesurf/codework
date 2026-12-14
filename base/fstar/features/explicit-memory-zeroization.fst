module ExplicitMemoryZeroization

module HS = FStar.HyperStack
open FStar.HyperStack.ST
module B = LowStar.Buffer
module U8 = FStar.UInt8
open LowStar.BufferOps
open Lib.Memzero0

let tag_and_wipe ()
  : Stack U8.t
      (requires fun _ -> True)
      (ensures fun h0 _ h1 -> B.modifies B.loc_none h0 h1) =
  push_frame ();
  let key_buf = B.alloca 0xA5uy 32ul in
  let tag = U8.logxor key_buf.(0ul) key_buf.(31ul) in
  // Extracts to an un-elidable volatile memory-clearing barrier in C.
  memzero #U8.t key_buf 32ul;
  pop_frame ();
  tag
