// Transpile xBase source to C: harbour greet.prg -> greet.c
FUNCTION Greet( cName )
   RETURN "Hello, " + cName + "!"

PROCEDURE Main()
   ? Greet( "Ada" )
   RETURN
