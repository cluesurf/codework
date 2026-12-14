module FixedWidthIntegers

module I8 = FStar.Int8
module U16 = FStar.UInt16
module I64 = FStar.Int64

let small : I8.t = 127y
let port : U16.t = 65535us
let counter : I64.t = 1000000000000L

let small_bytes : nat = I8.n / 8
let port_bytes : nat = U16.n / 8
let counter_bytes : nat = I64.n / 8

let verify_widths () : Lemma
  (small_bytes == 1 /\ port_bytes == 2 /\ counter_bytes == 8) = ()
