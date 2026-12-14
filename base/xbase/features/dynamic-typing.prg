FUNCTION DemoDynamic()
   LOCAL xSlot := 10
   LOCAL nSum  := xSlot + 5

   xSlot := "ten"
   RETURN { nSum, Len( xSlot ) }  // { 15, 3 }
