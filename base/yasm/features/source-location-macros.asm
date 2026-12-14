BITS 64
section .rodata
loc_file: db __FILE__, 0
loc_line: dq __LINE__

section .text
global log_here
log_here:
    lea rax, [rel loc_file]
    mov rdx, [rel loc_line]
    ret
