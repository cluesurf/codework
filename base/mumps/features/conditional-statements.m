; IF sets $TEST and argumentless ELSE (followed by two spaces) runs when $TEST is 0.
RECORDSIGN(N,LOG)
 NEW IDX
 SET IDX=$GET(LOG,0)+1
 IF N>0 DO
 . SET LOG(IDX)="pos"
 ELSE  IF N=0 DO
 . SET LOG(IDX)="zero"
 ELSE  DO
 . SET LOG(IDX)="neg"
 SET LOG=IDX
 QUIT

MAIN
 NEW LOG
 DO RECORDSIGN(4,.LOG)
 DO RECORDSIGN(0,.LOG)
 DO RECORDSIGN(-9,.LOG)
 WRITE LOG(1),",",LOG(2),",",LOG(3),! ; pos,zero,neg
 QUIT
