FUNCTION Halvings( n )
   LOCAL nSteps := 0

   DO WHILE n > 1
      n := Int( n / 2 )
      nSteps += 1
   ENDDO
   RETURN nSteps

PROCEDURE Main()
   ? Halvings( 1 ), Halvings( 16 ) // 0 4
   RETURN
