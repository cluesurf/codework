FUNCTION FirstEven( aNums )
   LOCAL nI

   FOR nI := 1 TO Len( aNums )
      IF aNums[ nI ] % 2 == 0
         RETURN aNums[ nI ]
      ENDIF
   NEXT
   RETURN -1

PROCEDURE Main()
   ? FirstEven( { 3, 7, 8, 10 } ) // 8
   RETURN
