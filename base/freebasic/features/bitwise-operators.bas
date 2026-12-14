Dim As UInteger maskA = &B1100
Dim As UInteger maskB = &B1010
Dim As UInteger bitAnd = maskA And maskB
Dim As UInteger bitOr  = maskA Or maskB
Dim As UInteger bitXor = maskA Xor maskB
Dim As UInteger bitNot = (Not maskA) And &B1111
Print bitAnd, bitOr, bitXor, bitNot
