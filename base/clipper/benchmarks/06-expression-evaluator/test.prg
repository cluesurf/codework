// Harness for Clipper expression evaluator
PROCEDURE Main( cP1, cP2, cP3, cP4 )
   LOCAL aAll := { cP1, cP2, cP3, cP4 }
   LOCAL nArgs := Min( PCount(), Len( aAll ) )
   LOCAL cPath := ""
   LOCAL nIters := 1
   LOCAL nIdx := 1
   LOCAL cContent, aLines

   DO WHILE nIdx <= nArgs
      IF aAll[ nIdx ] == "--iterations" .AND. nIdx < nArgs
         nIters := Int( Val( aAll[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSEIF Empty( cPath )
         cPath := aAll[ nIdx ]
         nIdx += 1
      ELSE
         nIdx += 1
      ENDIF
   ENDDO

   cContent := MemoRead( cPath )
   FOR nIdx := 1 TO nIters
      aLines := EvaluateLines( cContent )
   NEXT

   AEval( aLines, { | cLine | OutStd( cLine + Chr( 10 ) ) } )
   RETURN
