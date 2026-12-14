module WrappingArithmetic

module U8 = FStar.UInt8

let wrapped_add : U8.t = U8.add_mod 250uy 10uy
let wrapped_sub : U8.t = U8.sub_mod 2uy 5uy

let verify_wrapping () : Lemma
  (U8.v wrapped_add == 4 /\ U8.v wrapped_sub == 253) = ()
