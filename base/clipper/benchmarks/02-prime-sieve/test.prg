// Harness for Clipper prime sieve
PROCEDURE Main( cP1, cP2, cP3, cP4 )
   LOCAL aAll := { cP1, cP2, cP3, cP4 }
   LOCAL nArgs := Min( PCount(), Len( aAll ) )
   LOCAL nLimit := 1000000
   LOCAL nIters := 1
   LOCAL lSawLimit := .F.
   LOCAL nIdx := 1
   LOCAL aRes

   DO WHILE nIdx <= nArgs
      IF aAll[ nIdx ] == "--iterations" .AND. nIdx < nArgs
         nIters := Int( Val( aAll[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSEIF ! lSawLimit
         nLimit := Int( Val( aAll[ nIdx ] ) )
         lSawLimit := .T.
         nIdx += 1
      ELSE
         nIdx += 1
      ENDIF
   ENDDO

   FOR nIdx := 1 TO nIters
      aRes := SievePrimes( nLimit )
   NEXT

   OutStd( LTrim( Str( aRes[ 1 ], 20, 0 ) ) + " " + LTrim( Str( aRes[ 2 ], 20, 0 ) ) + " " + LTrim( Str( aRes[ 3 ], 20, 0 ) ) + Chr( 10 ) )
   RETURN
