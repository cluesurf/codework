FUNCTION CountLongWords( aWords )
   LOCAL nCount := 0
   LOCAL nI, nLen

   FOR nI := 1 TO Len( aWords )
      IF ( nLen := Len( aWords[ nI ] ) ) > 3
         nCount += 1
      ENDIF
   NEXT
   RETURN nCount

PROCEDURE Main()
   ? CountLongWords( { "sun", "moon", "star", "a" } ) // 2
   RETURN
