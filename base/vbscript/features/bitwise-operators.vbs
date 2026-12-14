Dim maskA, maskB
maskA = &HC ' 0b1100 (12)
maskB = &HA ' 0b1010 (10)
WScript.Echo (maskA And maskB)           ' 8  (0b1000)
WScript.Echo (maskA Or maskB)            ' 14 (0b1110)
WScript.Echo (maskA Xor maskB)           ' 6  (0b0110)
WScript.Echo ((Not maskA) And &HF)       ' 3  (0b0011)
