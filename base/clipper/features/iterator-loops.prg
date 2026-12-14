PROCEDURE Main()
   LOCAL aWords := { "ant", "bear", "cat" }
   LOCAL nTotal := 0

   AEval( aWords, { |cWord| nTotal += Len( cWord ) } )
   ? nTotal // 10
   RETURN
