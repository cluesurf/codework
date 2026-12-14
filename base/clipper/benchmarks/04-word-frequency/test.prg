// Harness for Clipper word frequency
PROCEDURE Main( cP1, cP2, cP3, cP4 )
   LOCAL aAll := { cP1, cP2, cP3, cP4 }
   LOCAL nArgs := Min( PCount(), Len( aAll ) )
   LOCAL cPath := ""
   LOCAL nTopN := 10
   LOCAL nIters := 1
   LOCAL nPos := 0
   LOCAL nIdx := 1
   LOCAL cContent, aLines

   DO WHILE nIdx <= nArgs
      IF aAll[ nIdx ] == "--iterations" .AND. nIdx < nArgs
         nIters := Int( Val( aAll[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSE
         nPos += 1
         IF nPos == 1
            cPath := aAll[ nIdx ]
         ELSEIF nPos == 2
            nTopN := Int( Val( aAll[ nIdx ] ) )
         ENDIF
         nIdx += 1
      ENDIF
   ENDDO

   cContent := IIf( Empty( cPath ), "", MemoRead( cPath ) )

   FOR nIdx := 1 TO nIters
      aLines := CountWords( cContent, nTopN )
   NEXT

   AEval( aLines, { | cLine | OutStd( cLine + Chr( 10 ) ) } )
   RETURN
