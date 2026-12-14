; ISO MUMPS folds case on all commands (SET/set/Set) and intrinsics ($GET/$get).
; Variable names stay case-sensitive in ISO MUMPS, so dynamic keys fold via $TRANSLATE.
FOLD(NAME)
 Quit $Translate(NAME,"abcdefghijklmnopqrstuvwxyz","ABCDEFGHIJKLMNOPQRSTUVWXYZ")

RUNCOUNTER()
 New STORE
 SET STORE($$FOLD("TotalCount"))=0
 set STORE($$FOLD("totalcount"))=$get(STORE($$FOLD("totalcount")))+1
 Set STORE($$FOLD("totalcount"))=$Get(STORE($$FOLD("totalcount")))+1
 QUIT $GET(STORE($$FOLD("TOTALCOUNT")))

MAIN
 Write $$RUNCOUNTER(),! ; 2
 Quit
