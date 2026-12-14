// Binary trees benchmark in Clipper 5.x
FUNCTION MakeTree( nDepth )
   IF nDepth <= 0
      RETURN NIL
   ENDIF
   RETURN { MakeTree( nDepth - 1 ), MakeTree( nDepth - 1 ) }

FUNCTION CheckTree( aNode )
   IF aNode == NIL
      RETURN 1
   ENDIF
   RETURN 1 + CheckTree( aNode[ 1 ] ) + CheckTree( aNode[ 2 ] )

STATIC FUNCTION Pow2( nExp )
   LOCAL nRes := 1
   LOCAL nI
   FOR nI := 1 TO nExp
      nRes *= 2
   NEXT
   RETURN nRes

FUNCTION RunBinaryTrees( nMaxDepth )
   LOCAL nMinDepth := 4
   LOCAL nEffMax := Max( nMinDepth + 2, nMaxDepth )
   LOCAL nStretchDepth := nEffMax + 1
   LOCAL cTab := Chr( 9 )
   LOCAL aLines := {}
   LOCAL aStretch, aLongLived, nDepth, nCount, nTotal, nI

   aStretch := MakeTree( nStretchDepth )
   AAdd( aLines, "stretch tree of depth " + LTrim( Str( nStretchDepth, 12, 0 ) ) + cTab + " check: " + LTrim( Str( CheckTree( aStretch ), 20, 0 ) ) )
   aStretch := NIL

   aLongLived := MakeTree( nEffMax )
   FOR nDepth := nMinDepth TO nEffMax STEP 2
      nCount := Pow2( nEffMax - nDepth + nMinDepth )
      nTotal := 0
      FOR nI := 1 TO nCount
         nTotal += CheckTree( MakeTree( nDepth ) )
      NEXT
      AAdd( aLines, LTrim( Str( nCount, 12, 0 ) ) + cTab + " trees of depth " + LTrim( Str( nDepth, 12, 0 ) ) + cTab + " check: " + LTrim( Str( nTotal, 20, 0 ) ) )
   NEXT

   AAdd( aLines, "long lived tree of depth " + LTrim( Str( nEffMax, 12, 0 ) ) + cTab + " check: " + LTrim( Str( CheckTree( aLongLived ), 20, 0 ) ) )
   RETURN aLines
