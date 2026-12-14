module ExpressionOrientedGrammar

let parity (n : int) : string =
  let label = if n % 2 = 0 then "even" else "odd" in
  label

let verify_parity () : Lemma (parity 4 == "even" /\ parity 7 == "odd") = ()
