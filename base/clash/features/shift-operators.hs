{-# LANGUAGE DataKinds #-}
module ShiftOperators where

import Clash.Prelude

leftShifted :: Signed 32
leftShifted = shiftL 3 2 -- 12

arithRight :: Signed 32
arithRight = shiftR (-16) 2 -- -4 (preserves sign bit)

logicalRight :: Unsigned 32
logicalRight = shiftR (bitCoerce (-16 :: Signed 32) :: Unsigned 32) 2 -- 1073741820
