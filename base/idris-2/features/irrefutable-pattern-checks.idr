module IrrefutablePatternChecks

unpackPair : (Int, Int) -> Int
unpackPair pair =
  let (x, y) = pair
  in x + y

-- A bare `let Just v = opt in v` is rejected because `Just v` is refutable;
-- Idris 2 requires an explicit fallback branch for refutable let patterns.
unpackOption : Maybe Int -> Int
unpackOption opt =
  let Just v = opt
    | Nothing => 0
  in v

pairSum : Int
pairSum = unpackPair (2, 5)
