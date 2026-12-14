10 HEAD$ = "node1" : MIDDLE$ = HEAD$ + "->node2" : TAIL$ = MIDDLE$ + "->node3"
20 ORPHANA$ = STRING$(200, "A") : ORPHANB$ = STRING$(200, "B")
30 ORPHANA$ = "" : ORPHANB$ = ""
40 FREEBYTES = FRE("")
50 PRINT TAIL$; " free="; FREEBYTES
60 END
