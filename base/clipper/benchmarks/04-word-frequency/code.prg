// ASCII word frequency counter with open-addressed hashing in Clipper 5.x
STATIC FUNCTION HashWord( cWord, nCap )
   LOCAL nHash := 5381
   LOCAL nI
   LOCAL nLen := Len( cWord )
   FOR nI := 1 TO nLen
      nHash := ( nHash * 33 + Asc( SubStr( cWord, nI, 1 ) ) ) % nCap
   NEXT
   RETURN nHash + 1

FUNCTION CountWords( cContent, nTopN )
   LOCAL nCap := 131072
   LOCAL aSlots := Array( nCap )
   LOCAL aEntries := {}
   LOCAL nLen := Len( cContent )
   LOCAL nTotal := 0
   LOCAL nUnique := 0
   LOCAL nI, nByte, nSlot, nEntryIdx, nLim
   LOCAL cCur := ""
   LOCAL aLines := {}

   AFill( aSlots, 0 )

   FOR nI := 1 TO nLen + 1
      nByte := IIf( nI <= nLen, Asc( SubStr( cContent, nI, 1 ) ), 0 )
      IF nByte >= 65 .AND. nByte <= 90
         cCur += Chr( nByte + 32 )
      ELSEIF nByte >= 97 .AND. nByte <= 122
         cCur += Chr( nByte )
      ELSEIF ! Empty( cCur )
         nTotal += 1
         nSlot := HashWord( cCur, nCap )
         DO WHILE .T.
            nEntryIdx := aSlots[ nSlot ]
            IF nEntryIdx == 0
               nUnique += 1
               AAdd( aEntries, { cCur, 1 } )
               aSlots[ nSlot ] := nUnique
               EXIT
            ELSEIF aEntries[ nEntryIdx ][ 1 ] == cCur
               aEntries[ nEntryIdx ][ 2 ] += 1
               EXIT
            ENDIF
            nSlot += 1
            IF nSlot > nCap
               nSlot := 1
            ENDIF
         ENDDO
         cCur := ""
      ENDIF
   NEXT

   IF nUnique > 1
      ASort( aEntries, , , { | a, b | IIf( a[ 2 ] != b[ 2 ], a[ 2 ] > b[ 2 ], a[ 1 ] < b[ 1 ] ) } )
   ENDIF

   nLim := Min( Max( 0, nTopN ), nUnique )
   FOR nI := 1 TO nLim
      AAdd( aLines, aEntries[ nI ][ 1 ] + " " + LTrim( Str( aEntries[ nI ][ 2 ], 16, 0 ) ) )
   NEXT
   AAdd( aLines, "total " + LTrim( Str( nTotal, 16, 0 ) ) + " unique " + LTrim( Str( nUnique, 16, 0 ) ) )
   RETURN aLines
