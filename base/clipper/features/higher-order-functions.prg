FUNCTION ApplyTwice( bFn, nValue )
   RETURN Eval( bFn, Eval( bFn, nValue ) )

PROCEDURE Main()
   ? ApplyTwice( { |nX| nX + 3 }, 4 ) // 10
   RETURN
