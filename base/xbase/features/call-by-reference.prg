PROCEDURE SwapValues( nLeft, nRight )
   LOCAL nSaved := nLeft
   nLeft  := nRight
   nRight := nSaved
   RETURN

PROCEDURE Main()
   LOCAL nAlpha := 10
   LOCAL nBeta  := 25
   SwapValues( @nAlpha, @nBeta )
   ? nAlpha, nBeta  // Prints 25 10
   RETURN
