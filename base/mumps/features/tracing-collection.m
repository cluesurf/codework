; MUMPS automatically collects its internal string pool; subscripted node graphs
; can be traced from live roots and swept with KILL to reclaim unreachable cycles.
COLLECT(HEAP,HEAD)
 NEW MARK,CUR,ID
 SET CUR=HEAD
 FOR  QUIT:CUR=""  QUIT:$DATA(MARK(CUR))  SET MARK(CUR)=1,CUR=$GET(HEAP(CUR,"next"))
 SET ID=""
 FOR  SET ID=$ORDER(HEAP(ID)) QUIT:ID=""  IF '$DATA(MARK(ID)) KILL HEAP(ID)
 QUIT

MAIN
 NEW HEAP,TAILVAL
 SET HEAP(1,"val")="head",HEAP(1,"next")=2
 SET HEAP(2,"val")="middle",HEAP(2,"next")=3
 SET HEAP(3,"val")="tail",HEAP(3,"next")=""
 SET HEAP(4,"val")="orphanA",HEAP(4,"next")=5
 SET HEAP(5,"val")="orphanB",HEAP(5,"next")=4
 DO COLLECT(.HEAP,1)
 SET TAILVAL=HEAP(HEAP(HEAP(1,"next"),"next"),"val")
 WRITE TAILVAL," ",$DATA(HEAP(4))," ",$DATA(HEAP(5)),! ; tail 0 0
 QUIT
