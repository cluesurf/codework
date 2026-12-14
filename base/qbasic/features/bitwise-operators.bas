DIM maskA AS INTEGER
DIM maskB AS INTEGER
maskA = &HC  ' 1100
maskB = &HA  ' 1010
PRINT (maskA AND maskB); (maskA OR maskB); (maskA XOR maskB); ((NOT maskA) AND &HF)
