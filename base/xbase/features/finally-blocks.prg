PROCEDURE RunWithCleanup( lShouldFail, aLog )
   LOCAL oErr
   BEGIN SEQUENCE WITH __BreakBlock()
      AAdd( aLog, "open" )
      IF lShouldFail
         Throw( ErrorNew( "APP", 1002, "Failure" ) )
      ENDIF
   RECOVER USING oErr
      // Error caught before ALWAYS executes
   ALWAYS
      AAdd( aLog, "closed" )
   END SEQUENCE
   RETURN
