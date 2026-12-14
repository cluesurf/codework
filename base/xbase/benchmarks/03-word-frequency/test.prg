// Harness for Harbour xBase word frequency
PROCEDURE Main( ... )
   LOCAL aParams := hb_AParams()
   LOCAL cPath := ""
   LOCAL nTopN := 10
   LOCAL nIters := 1
   LOCAL nPos := 0
   LOCAL nIdx := 1
   LOCAL cContent, aRes, aEntries, nTotal, nUnique, nLim

   DO WHILE nIdx <= Len( aParams )
      IF aParams[ nIdx ] == "--iterations" .AND. nIdx < Len( aParams )
         nIters := Int( Val( aParams[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSE
         nPos += 1
         IF nPos == 1
            cPath := aParams[ nIdx ]
         ELSEIF nPos == 2
            nTopN := Int( Val( aParams[ nIdx ] ) )
         ENDIF
         nIdx += 1
      ENDIF
   ENDDO

   cContent := iif( Empty( cPath ), "", hb_MemoRead( cPath ) )

   FOR nIdx := 1 TO nIters
      aRes := CountWords( cContent )
   NEXT

   aEntries := aRes[ 1 ]
   nTotal := aRes[ 2 ]
   nUnique := aRes[ 3 ]
   nLim := Min( nTopN, nUnique )

   FOR nIdx := 1 TO nLim
      OutStd( aEntries[ nIdx ][ 1 ] + " " + hb_ntos( aEntries[ nIdx ][ 2 ] ) + hb_eol() )
   NEXT
   OutStd( "total " + hb_ntos( nTotal ) + " unique " + hb_ntos( nUnique ) + hb_eol() )
   RETURN
