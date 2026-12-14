Option Explicit

Public Sub DemoBitwise()
    Dim maskA As Long, maskB As Long
    maskA = &HC  ' 1100b (12)
    maskB = &HA  ' 1010b (10)
    Debug.Print maskA And maskB         ' 8  (1000b)
    Debug.Print maskA Or maskB          ' 14 (1110b)
    Debug.Print maskA Xor maskB         ' 6  (0110b)
    Debug.Print (Not maskA) And &HF     ' 3  (0011b)
End Sub
