FUNCTION ReadAt( aNums, nIndex )
   RETURN aNums[ nIndex + 1 ]

PROCEDURE Main()
   LOCAL aNums := { 10, 20, 30 }
   LOCAL bPrev := ErrorBlock( { |oErr| Break( oErr ) } )
   LOCAL lOutOfBounds := .F.

   ? ReadAt( aNums, 2 ) // 30
   BEGIN SEQUENCE
      ? ReadAt( aNums, 5 )
   RECOVER
      lOutOfBounds := .T.
   END SEQUENCE
   ErrorBlock( bPrev )
   ? lOutOfBounds // .T.
   RETURN
