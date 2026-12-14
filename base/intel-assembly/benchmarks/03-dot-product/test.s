.intel_syntax noprefix

.section .rodata
.balign 8
vector_a:
    .quad 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .quad 10, 20, 30, 40, 50, 60, 70, 80

.section .bss
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    lea rdi, [rip + vector_a]
    lea rsi, [rip + vector_b]
    mov edx, 8
    call dot_product
    mov r12, rax

    lea r8, [rip + output_buffer + 31]
    mov byte ptr [r8], 10
    mov r9d, 1
    mov r10d, 10
.Lformat_loop:
    xor edx, edx
    div r10
    dec r8
    add dl, 48
    mov byte ptr [r8], dl
    inc r9
    test rax, rax
    jnz .Lformat_loop

    mov eax, 1
    mov edi, 1
    mov rsi, r8
    mov rdx, r9
    syscall

    xor edi, edi
    cmp r12, 2040
    je .Lexit
    mov edi, 1
.Lexit:
    mov eax, 60
    syscall
.size _start, .-_start
