; FOR var=start:step:stop iterates inclusively across a numeric range.
SUMSQUARES(START,STOP)
 NEW I,TOTAL
 SET TOTAL=0
 FOR I=START:1:STOP SET TOTAL=TOTAL+(I*I)
 QUIT TOTAL

MAIN
 WRITE $$SUMSQUARES(1,5),! ; 55
 WRITE $$SUMSQUARES(1,3),! ; 14
 QUIT
