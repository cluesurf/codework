FUNCTION ApplyTwice( bFn, nValue )
   RETURN Eval( bFn, Eval( bFn, nValue ) )

PROCEDURE Main()
   ? ApplyTwice( { | x | x + 3 }, 4 )  // Prints 10
   RETURN
