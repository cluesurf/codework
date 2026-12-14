; MUMPS local variables are dynamically scoped; NEW shadows a binding for the
; current frame and all callees until QUIT restores the caller's value.
SCALED(VALUE)
 QUIT VALUE*SCALE

WITHSCALETEN(VALUE)
 NEW SCALE
 SET SCALE=10
 QUIT $$SCALED(VALUE)

MAIN
 NEW SCALE
 SET SCALE=2
 WRITE $$SCALED(4),! ; 8
 WRITE $$WITHSCALETEN(4),! ; 40
 WRITE $$SCALED(4),! ; 8
 QUIT
