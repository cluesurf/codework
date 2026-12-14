PROCEDURE Main()
   LOCAL bAddOne := { |n| n + 1 }
   LOCAL bSquare := { |n| n * n }
   LOCAL aOps := { bAddOne, bSquare }
   LOCAL nValue := 3
   LOCAL nI

   FOR nI := 1 TO Len( aOps )
      nValue := Eval( aOps[ nI ], nValue )
   NEXT
   ? nValue // 16
   RETURN
