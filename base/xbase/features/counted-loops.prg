FUNCTION SumOfSquares()
   LOCAL nTotal := 0
   LOCAL nI

   FOR nI := 1 TO 5 STEP 1
      nTotal += nI * nI
   NEXT
   RETURN nTotal  // Returns 55
