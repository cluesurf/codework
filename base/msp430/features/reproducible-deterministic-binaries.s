; Deterministic object build: msp430-elf-as --no-execstack -o hello.o hello.s
; Zero timestamps, paths, or .ident metadata embedded in output sections
.section .rodata
hello_str:
    .asciz "Hello, Ada!"

.section .text
.global hello
hello:
    mov.w #hello_str, r12
    ret
