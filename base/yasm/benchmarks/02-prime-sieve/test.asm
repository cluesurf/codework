BITS 64
DEFAULT REL

EXTERN prime_sieve

SECTION .bss
ALIGN 8
sieve_flags:   RESB 1001
output_buffer: RESB 32

SECTION .text
GLOBAL _start
_start:
    lea rdi, [sieve_flags]
    mov esi, 1000
    call prime_sieve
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
    cmp r12, 168
    je .exit
    mov edi, 1
.exit:
    mov eax, 60
    syscall
