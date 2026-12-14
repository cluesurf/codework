FUNCTION SumAll( ... )
   LOCAL nTotal := 0
   LOCAL nVal

   FOR EACH nVal IN hb_AParams()
      nTotal += nVal
   NEXT
   RETURN nTotal

PROCEDURE Main()
   ? SumAll( 1, 2, 3, 4 )  // Prints 10
   RETURN
