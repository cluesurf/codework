; MUMPS uses leading sigils: % for shared/system names, ^ for persistent globals,
; $ for built-in intrinsics ($$ for user functions), and plain names for locals.
SUMMARIZESIGILS()
 NEW %COUNT,SCORES,KEY,LEN
 SET %COUNT=2
 SET SCORES(1)=10,SCORES(2)=20
 SET ^META("active")=1
 SET LEN=0,KEY=""
 FOR  SET KEY=$ORDER(SCORES(KEY)) QUIT:KEY=""  SET LEN=LEN+1
 KILL ^META("active")
 QUIT %COUNT+LEN

MAIN
 WRITE $$SUMMARIZESIGILS(),! ; 4
 QUIT
