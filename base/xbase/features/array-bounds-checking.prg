FUNCTION ReadAt( aNums, nIndex )
   // xBase arrays are 1-based; map 0-based index to 1-based slot
   RETURN aNums[ nIndex + 1 ]

PROCEDURE Main()
   LOCAL aNums := { 10, 20, 30 }
   LOCAL oErr
   ? ReadAt( aNums, 2 )  // Prints 30
   BEGIN SEQUENCE WITH __BreakBlock()
      ? ReadAt( aNums, 5 )  // Raises BASE/1132 Bound error
   RECOVER USING oErr
      ? oErr:description    // Prints Bound error
   END SEQUENCE
   RETURN
