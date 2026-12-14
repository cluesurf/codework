Option _Explicit

Dim binVal As Long, octVal As Long, hexVal As Long
binVal = &B101010
octVal = &O52
hexVal = &H2A

Print binVal; octVal; hexVal
Print (binVal = octVal) And (octVal = hexVal)
End
