module RefinementTypes

import Data.So

record NonZero where
  constructor MkNonZero
  value : Int
  0 nonZero : So (value /= 0)

divide : Int -> NonZero -> Int
divide numerator (MkNonZero divisor _) = div numerator divisor

quotient : Int
quotient = divide 20 (MkNonZero 4 Oh)

-- `MkNonZero 0 Oh` fails to typecheck because `So False` is uninhabited.
