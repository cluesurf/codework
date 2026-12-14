; Mutable local variables are created and updated with the SET command.
UPDATESCORE()
 NEW SCORE
 SET SCORE=10
 SET SCORE=SCORE+15
 SET SCORE=40
 QUIT SCORE

MAIN
 WRITE $$UPDATESCORE(),! ; 40
 QUIT
