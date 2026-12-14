PROCEDURE Main()
   LOCAL xSlot := 10
   LOCAL nSum := xSlot + 5

   xSlot := "ten"
   ? nSum, Len( xSlot ) // 15 3
   RETURN
