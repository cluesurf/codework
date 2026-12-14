module BitwiseOperators

import Data.Bits

maskA : Bits8
maskA = 0b1100

maskB : Bits8
maskB = 0b1010

andMask : Bits8
andMask = maskA .&. maskB

orMask : Bits8
orMask = maskA .|. maskB

xorMask : Bits8
xorMask = xor maskA maskB

notMask4 : Bits8
notMask4 = complement maskA .&. 0b1111
