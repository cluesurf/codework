; Caret-prefixed globals (^PATIENT) persist sparse hierarchical B-trees directly on disk.
MAIN
 NEW VISIT
 KILL ^PATIENT(101)
 SET ^PATIENT(101,"name")="Ada"
 SET ^PATIENT(101,"visits",2)="2026-05-01"
 SET ^PATIENT(101,"visits",7)="2026-06-14"
 WRITE ^PATIENT(101,"name"),! ; Ada
 SET VISIT=""
 FOR  SET VISIT=$ORDER(^PATIENT(101,"visits",VISIT)) QUIT:VISIT=""  DO
 . WRITE VISIT,": ",^PATIENT(101,"visits",VISIT),!
 QUIT
