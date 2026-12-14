BITS 64
DEFAULT REL

SECTION .rodata
hello_bytes: DB "Hello, world!", 10
hello_length EQU $ - hello_bytes

SECTION .text
GLOBAL hello_message
hello_message:
    lea rax, [hello_bytes]
    mov edx, hello_length
    ret
