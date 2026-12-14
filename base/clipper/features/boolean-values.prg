PROCEDURE Main()
   LOCAL lIsReady := .T.
   LOCAL lHasError := .F.
   LOCAL lCanProceed := lIsReady .AND. ! lHasError
   LOCAL lBlocked := ! lIsReady .OR. lHasError

   // Clipper logicals are distinct from numbers; ValType( .T. ) == "L"
   ? lCanProceed, lBlocked, ValType( lIsReady ) == ValType( 1 ) // .T. .F. .F.
   RETURN
