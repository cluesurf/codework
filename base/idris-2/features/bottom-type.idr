module BottomType

partial
fail : String -> Void
fail message = idris_crash message

partial
requirePositive : Int -> Int
requirePositive n =
  if n > 0
    then n
    else void (fail "expected positive integer")

validSample : Int
validSample = requirePositive 8
