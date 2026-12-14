module UnreachableExpressions

parityLabel : Int -> String
parityLabel n =
  case mod (abs n) 2 of
    0 => "even"
    1 => "odd"
    _ => idris_crash "unreachable parity remainder"

evenSample : String
evenSample = parityLabel 4

oddSample : String
oddSample = parityLabel 7
