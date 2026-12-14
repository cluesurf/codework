FUNCTION Halvings( n )
   LOCAL nSteps := 0

   DO WHILE n > 1
      n := Int( n / 2 )
      nSteps += 1
   ENDDO
   RETURN nSteps  // Returns 0 when n starts at 1
