FUNCTION MakeAdder( nOffset )
   LOCAL nCaptured := nOffset
   RETURN { |nValue| nValue + nCaptured }

PROCEDURE Main()
   LOCAL bAddTen := MakeAdder( 10 )
   ? Eval( bAddTen, 7 ) // 17
   RETURN
