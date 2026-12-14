; An argumentless FOR with a leading postconditional QUIT acts as a pretest while loop.
HALVINGS(N)
 NEW STEPS
 SET STEPS=0
 FOR  QUIT:N'>1  SET N=N\2,STEPS=STEPS+1
 QUIT STEPS

MAIN
 WRITE $$HALVINGS(16),! ; 4
 WRITE $$HALVINGS(1),! ; 0
 QUIT
