-- assert checks definitional equality by normalizing both sides at typecheck.
let append
    : forall (a : Type) -> List a -> List a -> List a
    = \(a : Type) -> \(xs : List a) -> \(ys : List a) -> xs # ys

let proofAdd = assert : 2 + 3 === 5

let proofAppend = assert : append Natural [ 1, 2 ] [ 3 ] === [ 1, 2, 3 ]

in  { proofAdd, proofAppend }
