// Served by harbour-lsp for hover signatures and go-to-definition
FUNCTION Greet( cName )
   RETURN "Hello, " + cName + "!"

PROCEDURE Main()
   LOCAL cMessage := Greet( "Ada" )
   ? cMessage
   RETURN
