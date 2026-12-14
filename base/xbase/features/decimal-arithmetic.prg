PROCEDURE Main()
   LOCAL nSum, nTotal

   SET FIXED ON
   SET DECIMALS TO 2
   nSum   := Round( 0.1 + 0.2, 2 )
   nTotal := Round( 19.99 * 3, 2 )
   ? nSum == 0.30, nTotal  // .T.  59.97
   RETURN
