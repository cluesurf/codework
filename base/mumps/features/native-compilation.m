; YottaDB compiles MUMPS source directly to native machine-code object files (.o):
;   $ydb_dist/mumps -object=hello.o hello.m
;   yottadb -run HELLO^hello
; Compiled .o files execute natively without reparsing source text.
HELLO
 WRITE "Hello, Ada!",! ; Hello, Ada!
 QUIT
