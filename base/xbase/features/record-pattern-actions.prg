PROCEDURE Main()
   LOCAL aLogs     := { "INFO ok", "ERROR disk", "WARN slow", "ERROR net" }
   LOCAL nErrors   := 0
   LOCAL aWarnings := {}
   LOCAL cLine

   FOR EACH cLine IN aLogs
      DO CASE
      CASE Left( cLine, 5 ) == "ERROR"
         nErrors += 1
      CASE Left( cLine, 4 ) == "WARN"
         AAdd( aWarnings, SubStr( cLine, 6 ) )
      ENDCASE
   NEXT
   ? nErrors, aWarnings[ 1 ]  // Prints 2 slow
   RETURN
