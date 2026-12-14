FUNCTION ParsePositive( cText )
   LOCAL nVal := Val( cText )
   IF nVal <= 0
      BREAK( "non_positive" )
   ENDIF
   RETURN nVal

FUNCTION ParseOrZero( cText )
   LOCAL nResult := 0
   LOCAL oErr
   BEGIN SEQUENCE
      nResult := ParsePositive( cText )
   RECOVER USING oErr
      nResult := 0
   END SEQUENCE
   RETURN nResult

PROCEDURE Main()
   ? ParseOrZero( "-4" ), ParseOrZero( "12" ) // 0 12
   RETURN
