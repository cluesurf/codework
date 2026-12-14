module Shadowing (shadowDemo) where

import Data.Functor.Identity (runIdentity)

shadowDemo :: Int
shadowDemo = runIdentity $ do
  value <- pure "42"
  value <- pure (read value :: Int)
  value <- pure (value * 2)
  pure value

main :: IO ()
main = print shadowDemo
