; Argumentless QUIT exits the FOR loop immediately on the first match,
; and QUIT expr returns early from the extrinsic function.
FIRSTEVEN(NUMS)
 NEW I,VAL,FOUND,RESULT
 IF '$GET(NUMS,0) QUIT -1
 SET FOUND=0,RESULT=-1
 FOR I=1:1:NUMS SET VAL=NUMS(I) IF (VAL#2)=0 SET FOUND=1,RESULT=VAL QUIT
 IF FOUND QUIT RESULT
 QUIT -1

MAIN
 NEW A,B
 SET A=4,A(1)=1,A(2)=3,A(3)=8,A(4)=10
 SET B=3,B(1)=1,B(2)=3,B(3)=5
 WRITE $$FIRSTEVEN(.A),! ; 8
 WRITE $$FIRSTEVEN(.B),! ; -1
 QUIT
