module DependentFunctions

import Data.Vect

firstElement : Vect (S n) a -> a
firstElement (x :: _) = x

sample : Vect 2 Int
sample = [10, 20]

result : Int
result = firstElement sample
