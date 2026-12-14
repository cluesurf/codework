module BitwiseOperators exposing (results)

import Bitwise


maskA : Int
maskA =
    0x0C


maskB : Int
maskB =
    0x0A


results : { bitAnd : Int, bitOr : Int, bitXor : Int, bitNot4 : Int }
results =
    { bitAnd = Bitwise.and maskA maskB
    , bitOr = Bitwise.or maskA maskB
    , bitXor = Bitwise.xor maskA maskB
    , bitNot4 = Bitwise.and 0x0F (Bitwise.complement maskA)
    }
