{-# LANGUAGE LinearTypes, MagicHash #-}
module ModesAndLayoutKinds (sumLocal) where

import GHC.Exts (Double (..), Double#, (+##))

data UnboxedTriple = UnboxedTriple Double# Double# Double#

sumLocal :: UnboxedTriple %1 -> Double
sumLocal (UnboxedTriple a b c) = D# (a +## b +## c)

main :: IO ()
main = print (sumLocal (UnboxedTriple 1.5## 2.5## 3.0##))
