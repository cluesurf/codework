FUNCTION DisplayName( cNickname )
   IF cNickname == NIL
      RETURN "guest"
   ENDIF
   RETURN cNickname

PROCEDURE Main()
   LOCAL cNickname := NIL
   ? DisplayName( cNickname ) // "guest"
   ? DisplayName( "" )        // ""
   RETURN
