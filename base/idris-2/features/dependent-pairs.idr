module DependentPairs

import Data.Vect

filterPos : List Int -> (n : Nat ** Vect n Int)
filterPos [] = (0 ** [])
filterPos (x :: xs) =
  let (k ** ys) = filterPos xs
  in if x > 0
       then (S k ** x :: ys)
       else (k ** ys)

positiveItems : (n : Nat ** Vect n Int)
positiveItems = filterPos [-1, 4, 0, 7]

emptyItems : (n : Nat ** Vect n Int)
emptyItems = filterPos [-3]
