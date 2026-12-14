module BlankDiscard where

import Clash.Prelude

secondValue :: (a, b) -> b
secondValue (_, second) = second

sample :: Int
sample = secondValue ("ignored", 42)
