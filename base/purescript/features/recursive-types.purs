module RecursiveTypes (IntList(..), sumList, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

data IntList
  = Empty
  | Cons Int IntList

sumList :: IntList -> Int
sumList Empty = 0
sumList (Cons head tail) = head + sumList tail

main :: Effect Unit
main = do
  logShow (sumList (Cons 1 (Cons 2 (Cons 3 Empty))))
  logShow (sumList Empty)
