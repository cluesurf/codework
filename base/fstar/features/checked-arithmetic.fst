module CheckedArithmetic

module U8 = FStar.UInt8

let checked_add (a b : U8.t) : option U8.t =
  if U8.(a <=^ (255uy -^ b)) then
    Some U8.(a +^ b)
  else
    None

let valid_sum : option U8.t = checked_add 200uy 50uy
let overflow_sum : option U8.t = checked_add 250uy 10uy

let verify_checked () : Lemma
  (valid_sum == Some 250uy /\ overflow_sum == None) = ()
