; MUMPS variables carry no static type declarations and hold numbers or strings dynamically.
DYNAMICSEQUENCE(OUT)
 NEW SLOT
 SET SLOT=10
 SET OUT(1)=SLOT+5
 SET SLOT="ten"
 SET OUT(2)=$LENGTH(SLOT)
 SET OUT=2
 QUIT

MAIN
 NEW RESULT
 DO DYNAMICSEQUENCE(.RESULT)
 WRITE RESULT(1),",",RESULT(2),! ; 15,3
 QUIT
