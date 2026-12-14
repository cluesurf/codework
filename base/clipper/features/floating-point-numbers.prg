FUNCTION CircleArea( nRadius )
   RETURN 3.141592653589793 * nRadius * nRadius

PROCEDURE Main()
   LOCAL nArea := CircleArea( 2.5 )
   LOCAL bPrev := ErrorBlock( { |oErr| Break( oErr ) } )
   LOCAL lZeroDivTrapped := .F.

   BEGIN SEQUENCE
      nArea += 1.0 / 0.0
   RECOVER
      lZeroDivTrapped := .T.
   END SEQUENCE
   ErrorBlock( bPrev )
   ? LTrim( Str( nArea, 18, 12 ) ), lZeroDivTrapped
   RETURN
