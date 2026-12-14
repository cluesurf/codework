BITS 64
section .text
global increment_demo
increment_demo:
    mov rcx, 5
    mov rax, rcx
    inc rcx
    inc rcx
    mov rdx, rcx
    ret
