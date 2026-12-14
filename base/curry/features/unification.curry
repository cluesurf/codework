module Unification (Node (..), Pair (..), unifyTerms, conflictingTerms) where

import Control.Search.AllValues (getAllValues)

data Node = Node Int Int
  deriving (Eq, Show)

data Pair = Pair Int Node
  deriving (Eq, Show)

unifyTerms :: (Int, Int, Int)
unifyTerms | Pair x (Node 3 y) =:= Pair 10 (Node z 20) = (x, y, z)
  where x, y, z free

conflictingTerms :: IO [Bool]
conflictingTerms = getAllValues (Pair 1 (Node 2 0) =:= Pair 1 (Node 3 0))

main :: IO ()
main = do
  print unifyTerms
  conflictingTerms >>= print
