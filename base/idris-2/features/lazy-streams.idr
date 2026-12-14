module LazyStreams

import Data.Stream

naturals : Stream Int
naturals = iterate (+ 1) 1

partial
filterStream : (a -> Bool) -> Stream a -> Stream a
filterStream pred (x :: xs) =
  if pred x
    then x :: filterStream pred xs
    else filterStream pred xs

partial
firstEvenNaturals : Nat -> List Int
firstEvenNaturals count =
  take count (filterStream (\n => mod n 2 == 0) naturals)
