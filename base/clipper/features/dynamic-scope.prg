MEMVAR nScale

FUNCTION Scaled( nValue )
   RETURN nValue * nScale

FUNCTION WithScaleTen( nValue )
   PRIVATE nScale := 10
   RETURN Scaled( nValue )

PROCEDURE Main()
   PRIVATE nScale := 2
   ? WithScaleTen( 4 ), Scaled( 4 ) // 40 8
   RETURN
