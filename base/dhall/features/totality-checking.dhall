-- Dhall guarantees termination for every expression via structural folds.
let length
    : forall (a : Type) -> List a -> Natural
    = \(a : Type) ->
      \(xs : List a) ->
        List/fold a xs Natural (\(_ : a) -> \(acc : Natural) -> acc + 1) 0

let _ = assert : length Natural [ 1, 2, 3 ] === 3

let _ = assert : length Natural ([] : List Natural) === 0

in  length
