FUNCTION TotalWordLength()
   LOCAL aWords := { "ant", "bear", "cat" }
   LOCAL nTotal := 0
   LOCAL cWord

   FOR EACH cWord IN aWords
      nTotal += Len( cWord )
   NEXT
   RETURN nTotal  // Returns 10
