FUNCTION BuildGreeting()
   LOCAL cGreeting := e"Hello, \"world\"\n"
   LOCAL lHasQuote := '"' $ cGreeting
   LOCAL lEndsLF   := Right( cGreeting, 1 ) == Chr( 10 )

   RETURN lHasQuote .AND. lEndsLF  // Returns .T.
