{-# LANGUAGE BinaryLiterals #-}
module RadixLiterals where

import Clash.Prelude

binVal, octVal, hexVal :: Unsigned 8
binVal = 0b101010
octVal = 0o52
hexVal = 0x2A

allEqual :: Bool
allEqual = binVal == octVal && octVal == hexVal && binVal == 42
