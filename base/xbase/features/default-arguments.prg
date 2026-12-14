FUNCTION Greet( cName, cPunctuation )
   hb_default( @cPunctuation, "!" )
   RETURN "Hello, " + cName + cPunctuation

PROCEDURE Main()
   ? Greet( "Ada" )       // Hello, Ada!
   ? Greet( "Ada", "?" )  // Hello, Ada?
   RETURN
