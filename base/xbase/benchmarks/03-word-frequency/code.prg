// ASCII word frequency counter using Harbour native hash tables and ASort
FUNCTION CountWords( cContent )
   LOCAL hCounts := hb_Hash()
   LOCAL nLen := hb_BLen( cContent )
   LOCAL nTotal := 0
   LOCAL nI, nByte
   LOCAL cCur := ""
   LOCAL aEntries, aKeys, nUnique, cKey

   hb_HCaseMatch( hCounts, .T. )

   FOR nI := 1 TO nLen
      nByte := hb_BCode( hb_BSubStr( cContent, nI, 1 ) )
      IF nByte >= 65 .AND. nByte <= 90
         cCur += Chr( nByte + 32 )
      ELSEIF nByte >= 97 .AND. nByte <= 122
         cCur += Chr( nByte )
      ELSEIF ! Empty( cCur )
         nTotal += 1
         hCounts[ cCur ] := hb_HGetDef( hCounts, cCur, 0 ) + 1
         cCur := ""
      ENDIF
   NEXT

   IF ! Empty( cCur )
      nTotal += 1
      hCounts[ cCur ] := hb_HGetDef( hCounts, cCur, 0 ) + 1
   ENDIF

   aKeys := hb_HKeys( hCounts )
   nUnique := Len( aKeys )
   aEntries := Array( nUnique )
   FOR nI := 1 TO nUnique
      cKey := aKeys[ nI ]
      aEntries[ nI ] := { cKey, hCounts[ cKey ] }
   NEXT

   IF nUnique > 1
      ASort( aEntries, , , { | a, b | IIf( a[ 2 ] != b[ 2 ], a[ 2 ] > b[ 2 ], a[ 1 ] < b[ 1 ] ) } )
   ENDIF

   RETURN { aEntries, nTotal, nUnique }
