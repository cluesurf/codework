module StateThreadEncapsulation (sumMutably) where

import Control.Monad.ST (runST)
import Data.Foldable (for_)
import Data.STRef (modifySTRef', newSTRef, readSTRef)

sumMutably :: [Int] -> Int
sumMutably items = runST $ do
  accumulator <- newSTRef 0
  for_ items (\item -> modifySTRef' accumulator (+ item))
  readSTRef accumulator

-- Returning an STRef from runST fails GHC's rank-2 rigid type variable check.

main :: IO ()
main = print (sumMutably [2, 4, 6])
