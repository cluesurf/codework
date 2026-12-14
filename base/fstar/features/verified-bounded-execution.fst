module VerifiedBoundedExecution

module Seq = FStar.Seq
module U8 = FStar.UInt8

let rec scan_header
  (header : Seq.seq U8.t{Seq.length header == 8})
  (index : nat{index <= 8})
  (acc : nat)
  : Tot nat (decreases (8 - index)) =
  if index = 8 then acc
  else scan_header header (index + 1) (acc + U8.v (Seq.index header index))

// An unbounded loop without a decreasing measure is rejected by `Tot`
// before code generation or loading.
let checksum (header : Seq.seq U8.t{Seq.length header == 8}) : Tot nat =
  scan_header header 0 0
