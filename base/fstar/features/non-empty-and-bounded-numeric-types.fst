module BoundedNumericTypes

type percentage = p:int{0 <= p /\ p <= 100}

let scale_score (p : percentage) : percentage = p

let valid_score : percentage = scale_score 75
// `scale_score 120` fails compile-time verification because 120 violates `p <= 100`.

let verify_score () : Lemma (valid_score == 75) = ()
