module TypesAsCompileTimeValues

module I32 = FStar.Int32

type pair_record (t : Type0) = {
  first : t;
  second : t;
}

let pair_of (t : Type0) : Type0 = pair_record t

let int_pair : pair_of I32.t = { first = 4l; second = 9l }
let bool_pair : pair_of bool = { first = true; second = false }

let pair_sum : I32.t = I32.(int_pair.first +%^ int_pair.second)

let verify_pairs () : Lemma (I32.v pair_sum == 13 /\ bool_pair.first == true) = ()
