FUNCTION BumpSlot( aCounts, bGetIndex )
   aCounts[ Eval( bGetIndex ) ] += 5
   RETURN aCounts

PROCEDURE Main()
   LOCAL aCounts := { 10, 20, 30 }
   LOCAL nCallCounter := 0
   LOCAL bGetIndex := { || nCallCounter += 1, 2 }

   BumpSlot( aCounts, bGetIndex )
   ? aCounts[ 2 ], nCallCounter // 25 1
   RETURN
