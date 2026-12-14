// Sieve of Eratosthenes in Harbour xBase
FUNCTION SievePrimes( nLimit )
   LOCAL aPrime, nP, nM, nI
   LOCAL nCount := 0
   LOCAL nLast := 0
   LOCAL nSum := 0

   IF nLimit < 2
      RETURN { 0, 0, 0 }
   ENDIF

   aPrime := Array( nLimit + 1 )
   AFill( aPrime, .T. )
   aPrime[ 1 ] := .F.
   aPrime[ 2 ] := .F.

   nP := 2
   DO WHILE nP * nP <= nLimit
      IF aPrime[ nP + 1 ]
         nM := nP * nP
         DO WHILE nM <= nLimit
            aPrime[ nM + 1 ] := .F.
            nM += nP
         ENDDO
      ENDIF
      nP += 1
   ENDDO

   FOR nI := 2 TO nLimit
      IF aPrime[ nI + 1 ]
         nCount += 1
         nLast := nI
         nSum += nI
      ENDIF
   NEXT

   RETURN { nCount, nLast, nSum }
