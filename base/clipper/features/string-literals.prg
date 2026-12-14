PROCEDURE Main()
   LOCAL cGreeting := e"Hello, \"world\"\n"
   LOCAL lHasQuote := '"' $ cGreeting
   LOCAL lEndsNewline := Right( cGreeting, 1 ) == Chr( 10 )

   ? Len( cGreeting ), lHasQuote, lEndsNewline // 15 .T. .T.
   RETURN
