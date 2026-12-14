{-# LANGUAGE MagicHash #-}
{-# LANGUAGE UnboxedTuples #-}
module WorldToken (greetWorld) where

import GHC.Exts (RealWorld, State#)
import GHC.IO (IO (..))

writeLine :: String -> State# RealWorld -> (# State# RealWorld, () #)
writeLine text world0 =
  case putStrLn text of
    IO action -> action world0

greetWorld :: State# RealWorld -> (# State# RealWorld, () #)
greetWorld world0 =
  case writeLine "hello" world0 of
    (# world1, () #) -> (# world1, () #)

main :: IO ()
main = IO greetWorld
