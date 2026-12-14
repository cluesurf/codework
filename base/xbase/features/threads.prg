FUNCTION PartialSum( aValues )
   LOCAL nSum := 0, nItem
   FOR EACH nItem IN aValues
      nSum += nItem
   NEXT
   RETURN nSum

PROCEDURE Main()
   LOCAL pT1, pT2, nSum1 := 0, nSum2 := 0
   pT1 := hb_threadStart( @PartialSum(), { 1, 2, 3 } )
   pT2 := hb_threadStart( @PartialSum(), { 4, 5, 6 } )
   hb_threadJoin( pT1, @nSum1 )
   hb_threadJoin( pT2, @nSum2 )
   ? nSum1 + nSum2  // Prints 21
   RETURN
