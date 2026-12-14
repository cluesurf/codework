BITS 64
DEFAULT REL

EXTERN dot_product

SECTION .rodata
ALIGN 8
vector_a: DQ 1, 2, 3, 4, 5, 6, 7, 8
vector_b: DQ 10, 20, 30, 40, 50, 60, 70, 80

SECTION .bss
output_buffer: RESB 32

SECTION .text
GLOBAL _start
_start:
    lea rdi, [vector_a]
    lea rsi, [vector_b]
    mov edx, 8
    call dot_product
    mov r12, rax

    lea r8, [output_buffer]
    add r8, 31
    mov byte [r8], 10
    mov r9d, 1
    mov r10d, 10
.format_loop:
    xor edx, edx
    div r10
    dec r8
    add dl, 48
    mov byte [r8], dl
    inc r9
    test rax, rax
    jnz .format_loop

    mov eax, 1
    mov edi, 1
    mov rsi, r8
    mov rdx, r9
    syscall

    xor edi, edi
    cmp r12, 2040
    je .exit
    mov edi, 1
.exit:
    mov eax, 60
    syscall
