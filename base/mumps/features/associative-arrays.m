; Every MUMPS variable is natively a sparse, ordered associative array.
LOOKUPUPDATEDSCORE(NAME)
 NEW SCORES
 SET SCORES("ada")=95
 SET SCORES("lin")=88
 SET SCORES("sam")=91
 SET SCORES("lin")=92
 QUIT $GET(SCORES(NAME),"")

MAIN
 WRITE $$LOOKUPUPDATEDSCORE("lin"),! ; 92
 WRITE $$LOOKUPUPDATEDSCORE("ada"),! ; 95
 QUIT
