// Harness for Clipper hello world
PROCEDURE Main( cP1, cP2, cP3, cP4 )
   LOCAL aAll := { cP1, cP2, cP3, cP4 }
   LOCAL nArgs := Min( PCount(), Len( aAll ) )
   LOCAL nIters := 1
   LOCAL nIdx := 1
   LOCAL cMsg := ""

   DO WHILE nIdx <= nArgs
      IF aAll[ nIdx ] == "--iterations" .AND. nIdx < nArgs
         nIters := Int( Val( aAll[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSE
         nIdx += 1
      ENDIF
   ENDDO

   FOR nIdx := 1 TO nIters
      cMsg := Greet()
   NEXT

   OutStd( cMsg + Chr( 10 ) )
   RETURN
