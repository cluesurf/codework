; YottaDB Direct Mode (yottadb -dir) provides an interactive REPL:
;   YDB>SET X=21
;   YDB>WRITE X*2,!
;   42
; Inside a routine, XECUTE evaluates lines against the same live local symbol table.
RUNREPL(LINES)
 NEW I,X
 FOR I=1:1:$GET(LINES,0) XECUTE LINES(I)
 QUIT

MAIN
 NEW SESSION
 SET SESSION=2
 SET SESSION(1)="SET X=21"
 SET SESSION(2)="WRITE X*2,!"
 DO RUNREPL(.SESSION) ; 42
 QUIT
