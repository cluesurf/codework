module ProofExtraction

let max_nat (a b : nat) : Tot nat =
  if a >= b then a else b

// `Lemma` lives in `Ghost` and is erased completely when extracted with
// `fstar.exe --codegen OCaml` or KaRaMeL, leaving only `max_nat`.
let max_ge_left (a b : nat) : Lemma (max_nat a b >= a) = ()

let verify_max () : Lemma (max_nat 3 8 == 8) =
  max_ge_left 3 8
