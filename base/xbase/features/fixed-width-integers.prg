PROCEDURE Main()
   LOCAL nSmall   := 127
   LOCAL nPort    := 65535
   LOCAL nCounter := 1000000000000
   LOCAL cInt8    := hb_BChar( nSmall )
   LOCAL cUInt16  := U2Bin( nPort )
   LOCAL cInt64   := L2Bin( nCounter % 4294967296 ) + L2Bin( Int( nCounter / 4294967296 ) )

   ? hb_BLen( cInt8 ), hb_BLen( cUInt16 ), hb_BLen( cInt64 )  // 1 2 8
   RETURN
