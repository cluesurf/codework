FUNCTION FirstEven( aNums )
   LOCAL nVal

   FOR EACH nVal IN aNums
      IF nVal % 2 == 0
         RETURN nVal
      ENDIF
   NEXT
   RETURN -1
