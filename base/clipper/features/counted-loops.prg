FUNCTION SumOfSquares()
   LOCAL nSum := 0
   LOCAL nI

   FOR nI := 1 TO 5 STEP 1
      nSum += nI * nI
   NEXT
   RETURN nSum

PROCEDURE Main()
   ? SumOfSquares() // 55
   RETURN
