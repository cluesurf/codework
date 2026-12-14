; XECUTE compiles and runs a MUMPS command string dynamically at runtime.
EVAL(EXPR)
 NEW CLEAN,RESULT
 SET CLEAN=$TRANSLATE(EXPR," ","")
 XECUTE "SET RESULT="_CLEAN
 QUIT RESULT

MAIN
 NEW SRC
 SET SRC="6 * 7"
 WRITE $$EVAL(SRC),! ; 42
 WRITE $$EVAL("10+(5*2)"),! ; 20
 QUIT
