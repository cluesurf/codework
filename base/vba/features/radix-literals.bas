Option Explicit

Public Sub CompareRadixLiterals()
    Dim decVal As Long
    Dim octVal As Long
    Dim hexVal As Long
    decVal = 42
    octVal = &O52
    hexVal = &H2A
    Debug.Print (decVal = octVal) And (octVal = hexVal) ' True
End Sub
