module ShiftOperators

import Data.Bits

leftShifted : Int32
leftShifted = shiftL (the Int32 3) 2

arithmeticRight : Int32
arithmeticRight = shiftR (the Int32 (-16)) 2

logicalRight : Bits32
logicalRight = shiftR (cast {to = Bits32} (the Int32 (-16))) 2
