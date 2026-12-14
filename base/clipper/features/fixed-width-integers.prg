PROCEDURE Main()
   LOCAL nSmall := 127
   LOCAL nPort := 65535
   LOCAL nCounter := 1000000000000
   LOCAL cInt8 := Chr( nSmall )
   LOCAL cUInt16 := I2Bin( nPort - 65536 )
   LOCAL cInt64 := L2Bin( Int( nCounter / 4294967296 ) ) + L2Bin( nCounter % 4294967296 )

   ? Len( cInt8 ), Len( cUInt16 ), Len( cInt64 ) // 1 2 8
   RETURN
