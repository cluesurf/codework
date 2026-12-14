module BitwiseOperators

module U8 = FStar.UInt8

let mask_a : U8.t = 0b1100uy
let mask_b : U8.t = 0b1010uy

let bit_and : U8.t = U8.logand mask_a mask_b
let bit_or : U8.t = U8.logor mask_a mask_b
let bit_xor : U8.t = U8.logxor mask_a mask_b
let bit_not_4 : U8.t = U8.logand (U8.lognot mask_a) 0b1111uy

let verify_bitwise () : Lemma
  (U8.v bit_and == 8 /\
   U8.v bit_or == 14 /\
   U8.v bit_xor == 6 /\
   U8.v bit_not_4 == 3) = ()
