#xcommand REPEAT <n> TIMES DO <stmt> => ;
   FOR _nIter := 1 TO <n> ; <stmt> ; NEXT

PROCEDURE Main()
   LOCAL nTotal := 0
   LOCAL _nIter

   REPEAT 3 TIMES DO nTotal += 1
   ? nTotal // 3
   RETURN
