STATIC s_nProbeCount := 0

FUNCTION SafeDivides( nDivisor, nDividend )
   RETURN nDivisor != 0 .AND. ( nDividend % nDivisor == 0 )

FUNCTION ProbeSideEffect()
   s_nProbeCount += 1
   RETURN .T.

PROCEDURE Main()
   LOCAL lDiv  := SafeDivides( 0, 10 )
   LOCAL lSkip := .T. .OR. ProbeSideEffect()
   ? lDiv, lSkip, s_nProbeCount  // .F. .T. 0
   RETURN
