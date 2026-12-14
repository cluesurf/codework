format ELF64 executable 3
entry _start

segment readable executable
include 'code.asm'

_start:
    mov rdi, vector_a
    mov rsi, vector_b
    mov edx, 8
    call dot_product
    mov r12, rax

    mov r8, output_buffer + 31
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

segment readable
vector_a dq 1, 2, 3, 4, 5, 6, 7, 8
vector_b dq 10, 20, 30, 40, 50, 60, 70, 80

segment readable writeable
output_buffer rb 32
