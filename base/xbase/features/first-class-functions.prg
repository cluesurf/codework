PROCEDURE Main()
   LOCAL aOps   := { { | x | x + 1 }, { | x | x * x } }
   LOCAL nValue := 3
   LOCAL bOp

   FOR EACH bOp IN aOps
      nValue := Eval( bOp, nValue )
   NEXT
   ? nValue  // Prints 16
   RETURN
