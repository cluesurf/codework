; Compiled into a portable SKILL context (.cxt) and run on the SKILL VM
procedure(hello()
  printf("Hello, Ada!\n")
)

; Context bytecode can be saved via saveContext and loaded via loadContext
hello()
