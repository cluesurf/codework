STATIC s_nCalls := 0

FUNCTION GetIndex()
   s_nCalls += 1
   RETURN 2

FUNCTION BumpSlot( aCounts, bGetIndex )
   aCounts[ Eval( bGetIndex ) ] += 5
   RETURN { aCounts[ 2 ], s_nCalls }  // Index evaluated once
