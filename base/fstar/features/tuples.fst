module Tuples

let pioneer : string & int = ("Ada", 1843)
let first_elem : string = fst pioneer
let second_elem : int = snd pioneer

let verify_tuple () : Lemma (first_elem == "Ada" /\ second_elem == 1843) = ()
