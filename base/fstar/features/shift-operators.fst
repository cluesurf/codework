module ShiftOperators

module I32 = FStar.Int32
module U32 = FStar.UInt32
module Cast = FStar.Int.Cast

let left_shifted : U32.t = U32.shift_left 3ul 2ul
let arith_right : I32.t = I32.shift_arithmetic_right (-16l) 2ul
let logical_right : U32.t = U32.shift_right (Cast.int32_to_uint32 (-16l)) 2ul

let verify_shifts () : Lemma
  (U32.v left_shifted == 12 /\
   I32.v arith_right == -4 /\
   U32.v logical_right == 1073741820) = ()
