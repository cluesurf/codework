// Harness for Clipper binary trees
PROCEDURE Main( cP1, cP2, cP3, cP4 )
   LOCAL aAll := { cP1, cP2, cP3, cP4 }
   LOCAL nArgs := Min( PCount(), Len( aAll ) )
   LOCAL nMaxDepth := 14
   LOCAL nIters := 1
   LOCAL lSawDepth := .F.
   LOCAL nIdx := 1
   LOCAL aLines := {}

   DO WHILE nIdx <= nArgs
      IF aAll[ nIdx ] == "--iterations" .AND. nIdx < nArgs
         nIters := Int( Val( aAll[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSEIF ! lSawDepth
         nMaxDepth := Int( Val( aAll[ nIdx ] ) )
         lSawDepth := .T.
         nIdx += 1
      ELSE
         nIdx += 1
      ENDIF
   ENDDO

   FOR nIdx := 1 TO nIters
      aLines := RunBinaryTrees( nMaxDepth )
   NEXT

   AEval( aLines, { | cLine | OutStd( cLine + Chr( 10 ) ) } )
   RETURN
