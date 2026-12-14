PROCEDURE Main()
   LOCAL aTail := { "tail", NIL }
   LOCAL aMiddle := { "middle", aTail }
   LOCAL aHead := { "head", aMiddle }
   LOCAL aOrphanA := { "orphanA", NIL }
   LOCAL aOrphanB := { "orphanB", aOrphanA }

   aOrphanA[ 2 ] := aOrphanB
   aOrphanA := NIL
   aOrphanB := NIL
   hb_gcAll()
   ? aHead[ 1 ], aHead[ 2 ][ 2 ][ 1 ] // "head" "tail"
   RETURN
