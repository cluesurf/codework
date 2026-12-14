Dim As Integer fromBin = &B101010
Dim As Integer fromOct = &O52
Dim As Integer fromHex = &H2A
Dim As Boolean allEqual = (fromBin = 42) AndAlso (fromOct = 42) AndAlso (fromHex = 42)
Print fromBin, fromOct, fromHex, allEqual
