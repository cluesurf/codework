// Harness for Harbour xBase matrix multiplication
PROCEDURE Main( ... )
   LOCAL aParams := hb_AParams()
   LOCAL cPath := ""
   LOCAL nIters := 1
   LOCAL nIdx := 1
   LOCAL cRaw, aToks, nSize, nTotal, aMatA, aMatB, aRes

   DO WHILE nIdx <= Len( aParams )
      IF aParams[ nIdx ] == "--iterations" .AND. nIdx < Len( aParams )
         nIters := Int( Val( aParams[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSEIF Empty( cPath )
         cPath := aParams[ nIdx ]
         nIdx += 1
      ELSE
         nIdx += 1
      ENDIF
   ENDDO

   cRaw := hb_MemoRead( cPath )
   cRaw := StrTran( cRaw, Chr( 13 ), " " )
   cRaw := StrTran( cRaw, Chr( 10 ), " " )
   cRaw := StrTran( cRaw, Chr( 9 ), " " )
   aToks := hb_ATokens( AllTrim( cRaw ), " ", .F., .F. )
   aToks := AEval( aToks, { | x | x } )

   LOCAL aNums := {}
   FOR nIdx := 1 TO Len( aToks )
      IF ! Empty( aToks[ nIdx ] )
         AAdd( aNums, aToks[ nIdx ] )
      ENDIF
   NEXT

   nSize := Int( Val( aNums[ 1 ] ) )
   nTotal := nSize * nSize
   aMatA := Array( nTotal )
   aMatB := Array( nTotal )
   FOR nIdx := 1 TO nTotal
      aMatA[ nIdx ] := Val( aNums[ 1 + nIdx ] )
   NEXT
   FOR nIdx := 1 TO nTotal
      aMatB[ nIdx ] := Val( aNums[ 1 + nTotal + nIdx ] )
   NEXT

   FOR nIdx := 1 TO nIters
      aRes := MultiplyMatrices( nSize, aMatA, aMatB )
   NEXT

   OutStd( "size " + hb_ntos( aRes[ 1 ] ) + hb_eol() )
   OutStd( "trace " + FormatFixed6( aRes[ 2 ] ) + hb_eol() )
   OutStd( "sum " + FormatFixed6( aRes[ 3 ] ) + hb_eol() )
   OutStd( "corners " + FormatFixed6( aRes[ 4 ] ) + " " + FormatFixed6( aRes[ 5 ] ) + " " + FormatFixed6( aRes[ 6 ] ) + hb_eol() )
   RETURN
