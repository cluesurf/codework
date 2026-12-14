// Dense IEEE-754 double i-k-j matrix multiplication in Harbour xBase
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
      nRowI := nI * nSize
      FOR nJ := 0 TO nSize - 1
         nSum += aMatC[ nRowI + nJ + 1 ]
      NEXT
   NEXT

   nMid := Int( nSize / 2 )
   RETURN { nSize, nTrace, nSum, aMatC[ 1 ], aMatC[ nMid * nSize + nMid + 1 ], aMatC[ nTotal ] }

FUNCTION FormatFixed6( nVal )
   RETURN LTrim( Str( nVal, 24, 6 ) )
