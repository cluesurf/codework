; MUMPS interpreters execute plain .m source directly without a prior compile step:
;   mumps hello.m
;   yottadb -run %XCMD 'WRITE "Hello, Ada!",!'
GREET(NAME)
 QUIT "Hello, "_NAME_"!"

HELLO
 WRITE $$GREET("Ada"),! ; Hello, Ada!
 QUIT
