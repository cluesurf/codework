{-# LANGUAGE DataKinds #-}
module ArbitraryBitWidthIntegers where

import Clash.Prelude

type U5  = Unsigned 5
type I12 = Signed 12

sumOk :: U5
sumOk = (12 :: U5) + 7 -- 19

wrapped :: U5
wrapped = (31 :: U5) + 1 -- wraps at 5 bits to 0

widened :: Unsigned 6
widened = add (31 :: U5) (1 :: U5) -- 32 with carry bit preserved

signedSample :: I12
signedSample = (-2048 :: I12) + 2047 -- -1
