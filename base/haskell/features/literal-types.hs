{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}
module LiteralTypes (Direction (..), step) where

import GHC.TypeLits (Symbol)

data Direction (d :: Symbol) where
  North :: Direction "north"
  South :: Direction "south"
  East :: Direction "east"
  West :: Direction "west"

step :: Direction d -> (Int, Int)
step North = (0, 1)
step South = (0, -1)
step East = (1, 0)
step West = (-1, 0)

-- Misspelled literal types have no valid constructor:
-- bad :: Direction "nroth"

main :: IO ()
main = print (step North, step East)
