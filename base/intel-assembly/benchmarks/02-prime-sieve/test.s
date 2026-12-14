.intel_syntax noprefix

.section .bss
.balign 8
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    lea rdi, [rip + sieve_flags]
    mov esi, 1000
    call prime_sieve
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
    cmp r12, 168
    je .Lexit
    mov edi, 1
.Lexit:
    mov eax, 60
    syscall
.size _start, .-_start
