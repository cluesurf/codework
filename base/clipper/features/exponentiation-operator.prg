PROCEDURE Main()
   LOCAL nNested := 2 ** ( 3 ** 2 )
   LOCAL nChained := 2 ** 3 ** 2
   LOCAL nNegated := -2 ** 2

   ? nNested, nChained, nNegated // 512, dialect precedence, -4
   RETURN
