module DelayedGoals (freeze, runValid, runFailing) where

import Control.Search.AllValues (getAllValues)

-- ensureNotFree suspends evaluation until x is bound to a concrete value.
freeze :: Data a => a -> (a -> Bool) -> Bool
freeze x predicate = predicate (ensureNotFree x)

runWith :: Int -> Int
runWith value | freeze x (> 10) & (x =:= value) = x
  where x free

runValid :: IO [Int]
runValid = getAllValues (runWith 15)

runFailing :: IO [Int]
runFailing = getAllValues (runWith 5)

main :: IO ()
main = do
  runValid >>= print
  runFailing >>= print
