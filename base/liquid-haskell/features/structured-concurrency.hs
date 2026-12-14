-- Uses the standard async library for lexically scoped child tasks.
module StructuredConcurrency (scopedSum) where

import Control.Concurrent.Async (concurrently)

scopedSum :: IO Int
scopedSum = do
  (left, right) <- concurrently (pure (2 * 21)) (pure (1 + 1))
  pure (left + right)

main :: IO ()
main = scopedSum >>= print
