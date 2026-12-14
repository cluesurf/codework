MEMVAR scale

FUNCTION Scaled( nValue )
   RETURN nValue * scale

FUNCTION WithScaleTen( nValue )
   PRIVATE scale := 10
   RETURN Scaled( nValue )

PROCEDURE Main()
   PRIVATE scale := 2
   ? WithScaleTen( 4 )  // Prints 40
   ? Scaled( 4 )        // Prints 8
   RETURN
