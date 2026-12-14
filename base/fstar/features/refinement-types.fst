module RefinementTypes

type non_zero = x:int{x <> 0}

let divide (n : int) (d : non_zero) : int =
  n / d

// `divide 20 0` fails static verification because `0` violates `x <> 0`.
let verify_divide () : Lemma (divide 20 4 == 5) = ()
