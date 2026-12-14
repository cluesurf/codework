FUNCTION DemoTracingGC()
   LOCAL aTail   := { "tail", NIL }
   LOCAL aMiddle := { "middle", aTail }
   LOCAL aHead   := { "head", aMiddle }
   LOCAL aOrphanA := { NIL }
   LOCAL aOrphanB := { aOrphanA }

   aOrphanA[ 1 ] := aOrphanB  // Unreachable cycle once cleared
   aOrphanA := NIL
   aOrphanB := NIL
   hb_gcAll( .T. )            // Reclaims cycle, keeps aHead chain
   RETURN aHead[ 2 ][ 2 ][ 1 ]  // Returns "tail"
