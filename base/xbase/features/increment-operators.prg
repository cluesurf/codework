PROCEDURE Main()
   LOCAL nCounter := 5
   LOCAL nBefore  := nCounter++
   LOCAL nAfter   := ++nCounter

   ? nBefore, nAfter, nCounter  // Prints 5 7 7
   RETURN
