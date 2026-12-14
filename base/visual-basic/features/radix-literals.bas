Option Explicit

Public Function FromBinary(ByVal Bits As String) As Long
    Dim I As Long
    For I = 1 To Len(Bits)
        FromBinary = FromBinary * 2 + CLng(Mid$(Bits, I, 1))
    Next I
End Function

Public Sub Main()
    Dim BinVal As Long, OctVal As Long, HexVal As Long
    BinVal = FromBinary("101010") ' 42
    OctVal = &O52                 ' 42 (octal literal)
    HexVal = &H2A                 ' 42 (hexadecimal literal)
    Debug.Print (BinVal = OctVal) And (OctVal = HexVal) ' True
End Sub
