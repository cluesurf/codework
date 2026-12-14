// Dense IEEE-754 double i-k-j matrix multiplication in Clipper 5.x
FUNCTION FormatFixed6( nVal )
   LOCAL nClean := IIf( Abs( nVal ) < 0.000000000001, 0.0, nVal )
   LOCAL cText := LTrim( Str( nClean, 24, 6 ) )
   IF cText == "-0.000000"
      RETURN "0.000000"
   ENDIF
   RETURN cText

FUNCTION ParseMatrices( cRaw )
   LOCAL nLen := Len( cRaw )
   LOCAL aToks := {}
   LOCAL cCur := ""
   LOCAL nI, nCh, nSize, nTotal, aMatA, aMatB

   FOR nI := 1 TO nLen + 1
      nCh := IIf( nI <= nLen, Asc( SubStr( cRaw, nI, 1 ) ), 32 )
      IF nCh == 32 .OR. nCh == 9 .OR. nCh == 10 .OR. nCh == 13
         IF ! Empty( cCur )
            AAdd( aToks, cCur )
            cCur := ""
         ENDIF
      ELSE
         cCur += Chr( nCh )
      ENDIF
   NEXT

   nSize := Int( Val( aToks[ 1 ] ) )
   nTotal := nSize * nSize
   aMatA := Array( nTotal )
   aMatB := Array( nTotal )
   FOR nI := 1 TO nTotal
      aMatA[ nI ] := Val( aToks[ 1 + nI ] )
      aMatB[ nI ] := Val( aToks[ 1 + nTotal + nI ] )
   NEXT
   RETURN { nSize, aMatA, aMatB }

FUNCTION MultiplyMatrices( nSize, aMatA, aMatB )
   LOCAL nTotal := nSize * nSize
   LOCAL aMatC := Array( nTotal )
   LOCAL nI, nJ, nK, nRowI, nRowK, nMid
   LOCAL nAik, nTrace := 0.0, nSum := 0.0

   AFill( aMatC, 0.0 )

   FOR nI := 0 TO nSize - 1
      nRowI := nI * nSize
      FOR nK := 0 TO nSize - 1
         nAik := aMatA[ nRowI + nK + 1 ]
         nRowK := nK * nSize
         FOR nJ := 0 TO nSize - 1
            aMatC[ nRowI + nJ + 1 ] += nAik * aMatB[ nRowK + nJ + 1 ]
         NEXT
      NEXT
   NEXT

   FOR nI := 0 TO nSize - 1
      nTrace += aMatC[ nI * nSize + nI + 1 ]
   NEXT
   FOR nI := 1 TO nTotal
      nSum += aMatC[ nI ]
   NEXT

   nMid := Int( nSize / 2 )
   RETURN { ;
      "size " + LTrim( Str( nSize, 12, 0 ) ), ;
      "trace " + FormatFixed6( nTrace ), ;
      "sum " + FormatFixed6( nSum ), ;
      "corners " + FormatFixed6( aMatC[ 1 ] ) + " " + FormatFixed6( aMatC[ nMid * nSize + nMid + 1 ] ) + " " + FormatFixed6( aMatC[ nTotal ] ) ;
   }
