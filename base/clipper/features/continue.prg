FUNCTION SumPositive( aItems )
   LOCAL nTotal := 0
   LOCAL nI

   FOR nI := 1 TO Len( aItems )
      IF aItems[ nI ] < 0
         LOOP
      ENDIF
      nTotal += aItems[ nI ]
   NEXT
   RETURN nTotal

PROCEDURE Main()
   ? SumPositive( { 3, -1, 4, -2, 5 } ) // 12
   RETURN
