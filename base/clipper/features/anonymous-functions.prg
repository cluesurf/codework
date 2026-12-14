FUNCTION MakeAdder( nStep )
   RETURN { |nValue| nValue + nStep }

PROCEDURE Main()
   LOCAL bAddFive := MakeAdder( 5 )
   ? Eval( bAddFive, 7 ) // 12
   RETURN
