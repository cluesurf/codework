; GOTO transfers control directly to a label within the same stack frame.
PROCESS(OK1,OK2)
 NEW STATUS
 SET STATUS="ok"
 IF 'OK1 SET STATUS="err1" GOTO CLEANUP
 IF 'OK2 SET STATUS="err2" GOTO CLEANUP
CLEANUP
 SET STATUS=STATUS_"+cleaned"
 QUIT STATUS

MAIN
 WRITE $$PROCESS(1,1),! ; ok+cleaned
 WRITE $$PROCESS(0,1),! ; err1+cleaned
 WRITE $$PROCESS(1,0),! ; err2+cleaned
 QUIT
