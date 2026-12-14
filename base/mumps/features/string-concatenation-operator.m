; MUMPS uses underscore (_) exclusively for string concatenation.
CONCAT(FIRST,SECOND,THIRD)
 QUIT FIRST_SECOND_$GET(THIRD,"")

MAIN
 NEW FIRST,LAST,FULLNAME
 SET FIRST="Ada",LAST="Lovelace"
 SET FULLNAME=FIRST_" "_LAST
 WRITE FULLNAME,! ; Ada Lovelace
 WRITE $$CONCAT("Ada"," ","Lovelace"),! ; Ada Lovelace
 WRITE $$CONCAT("v","2"),! ; v2
 QUIT
