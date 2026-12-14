PROCEDURE Main()
   LOCAL lIsReady  := .T.
   LOCAL lHasError := .F.

   ? lIsReady .AND. ! lHasError  // .T.
   ? ! lIsReady .OR. lHasError   // .F.
   // Strict logical type: IF 1 raises BASE/1066 Argument error
   ? ValType( lIsReady ) == "L"  // .T.
   RETURN
