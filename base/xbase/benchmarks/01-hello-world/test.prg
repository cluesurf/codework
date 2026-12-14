// Harness for Harbour xBase hello world
PROCEDURE Main( ... )
   LOCAL aParams := hb_AParams()
   LOCAL nIters := 1
   LOCAL nIdx := 1
   LOCAL cMsg := ""

   DO WHILE nIdx <= Len( aParams )
      IF aParams[ nIdx ] == "--iterations" .AND. nIdx < Len( aParams )
         nIters := Int( Val( aParams[ nIdx + 1 ] ) )
         IF nIters < 1
            nIters := 1
         ENDIF
         nIdx += 2
      ELSE
         nIdx += 1
      ENDIF
   ENDDO

   FOR nIdx := 1 TO nIters
      cMsg := HelloWorld()
   NEXT

   OutStd( cMsg + hb_eol() )
   RETURN
