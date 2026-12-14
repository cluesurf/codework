#xcommand UNLESS <cond> DO <stmt> => IF !( <cond> ) ; <stmt> ; ENDIF

PROCEDURE Main()
   LOCAL nTotal := 0

   UNLESS .F. DO nTotal := 99
   UNLESS .T. DO nTotal := 0
   ? nTotal // 99
   RETURN
