FUNCTION SumPositives()
   LOCAL aItems := { 3, -1, 4, -2, 5 }
   LOCAL nTotal := 0
   LOCAL nItem

   FOR EACH nItem IN aItems
      IF nItem < 0
         LOOP
      ENDIF
      nTotal += nItem
   NEXT
   RETURN nTotal  // Returns 12
