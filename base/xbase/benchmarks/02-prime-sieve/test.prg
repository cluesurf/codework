// Harness for Harbour xBase prime sieve
PROCEDURE Main( ... )
   LOCAL aParams := hb_AParams()
   LOCAL nLimit := 1000000
   LOCAL nIters := 1
   LOCAL lSawLimit := .F.
   LOCAL nIdx := 1
   LOCAL aRes

   DO WHILE nIdx <= Len( aParams )
      IF aParams[ nIdx ] == "--iterations" .AND. nIdx < Len( aParams )
         nIters := Int( Val( aParams[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSEIF ! lSawLimit
         nLimit := Int( Val( aParams[ nIdx ] ) )
         lSawLimit := .T.
         nIdx += 1
      ELSE
         nIdx += 1
      ENDIF
   ENDDO

   FOR nIdx := 1 TO nIters
      aRes := SievePrimes( nLimit )
   NEXT

   OutStd( hb_ntos( aRes[ 1 ] ) + " " + hb_ntos( aRes[ 2 ] ) + " " + hb_ntos( aRes[ 3 ] ) + hb_eol() )
   RETURN
