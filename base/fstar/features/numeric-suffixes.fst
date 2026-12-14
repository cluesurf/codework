module NumericSuffixes

module U8 = FStar.UInt8
module I64 = FStar.Int64
module U32 = FStar.UInt32
module R = FStar.Real

let small : U8.t = 255uy
let wide : I64.t = 1000L
let ratio : R.real = 0.5R
let word32 : U32.t = 1ul

let small_bytes : nat = U8.n / 8
let wide_bytes : nat = I64.n / 8
let word32_bytes : nat = U32.n / 8

let verify_sizes () : Lemma
  (small_bytes == 1 /\ wide_bytes == 8 /\ word32_bytes == 4) = ()
