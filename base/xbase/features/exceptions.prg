FUNCTION ParsePositive( cText )
   LOCAL nVal := Val( cText )
   IF nVal <= 0
      Throw( ErrorNew( "APP", 1001, "NonPositive", cText ) )
   ENDIF
   RETURN nVal

FUNCTION SafeParse( cText )
   LOCAL oErr, nResult := 0
   BEGIN SEQUENCE WITH __BreakBlock()
      nResult := ParsePositive( cText )
   RECOVER USING oErr
      nResult := 0
   END SEQUENCE
   RETURN nResult
