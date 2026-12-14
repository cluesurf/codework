Option _Explicit

Dim maskA As Long, maskB As Long
maskA = &B1100
maskB = &B1010

Print maskA And maskB
Print maskA Or maskB
Print maskA Xor maskB
Print (Not maskA) And &B1111
End
