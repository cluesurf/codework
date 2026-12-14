module SelectiveImports

namespace Stats
  export
  minVal : Int -> Int -> Int
  minVal a b = if a <= b then a else b

  export
  maxVal : Int -> Int -> Int
  maxVal a b = if a >= b then a else b

  export
  absVal : Int -> Int
  absVal x = if x < 0 then negate x else x

%hide Stats.absVal

low : Int
low = minVal 3 7

high : Int
high = maxVal 3 7

-- Referencing `absVal (-3)` here is rejected as an unbound name.
