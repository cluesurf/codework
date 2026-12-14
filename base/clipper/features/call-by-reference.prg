PROCEDURE SwapValues( nLeft, nRight )
   LOCAL nTemp := nLeft
   nLeft := nRight
   nRight := nTemp
   RETURN

PROCEDURE Main()
   LOCAL nAlpha := 10
   LOCAL nBeta := 25
   SwapValues( @nAlpha, @nBeta )
   ? nAlpha, nBeta // 25 10
   RETURN
