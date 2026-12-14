def sumDoubled : Nat :=
  let nums := cons. 1 (cons. 2 (cons. 3 nil.)) in
  let doubled := map (x |-> mul x 2) nums in
  fold add 0 doubled -- inferred as Nat, evaluates to 12
