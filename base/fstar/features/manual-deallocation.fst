module ManualDeallocation

module HS = FStar.HyperStack
open FStar.HyperStack.ST
module B = LowStar.Buffer
module U32 = FStar.UInt32
open LowStar.BufferOps

let sum_heap_and_free () : St U32.t =
  let buf = B.malloc HS.root 0ul 4ul in
  buf.(0ul) <- 5ul;
  buf.(1ul) <- 10ul;
  buf.(2ul) <- 15ul;
  buf.(3ul) <- 20ul;
  let total = U32.(buf.(0ul) +%^ buf.(1ul) +%^ buf.(2ul) +%^ buf.(3ul)) in
  B.free buf;
  let cleared : B.buffer U32.t = B.null in
  let _ = cleared in
  total
