Local $hexVal = 0x2A
Local $decVal = 42
Local $octVal = 5 * 8 + 2
Local $binVal = BitOR(BitShift(1, -5), BitShift(1, -3), BitShift(1, -1))
ConsoleWrite(($hexVal = $decVal And $octVal = $decVal And $binVal = $decVal) & @CRLF)
