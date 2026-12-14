OPTION CASEMAP:NONE

EXTERN GetStdHandle:PROC
EXTERN WriteFile:PROC
EXTERN ExitProcess:PROC

.data?
sieve_flags   BYTE 1001 DUP (?)
output_buffer BYTE 32 DUP (?)

INCLUDE code.asm

.code
main PROC
    sub rsp, 56

    lea rcx, sieve_flags
    mov edx, 1000
    call prime_sieve
    mov r12, rax

    lea r8, output_buffer
    add r8, 31
    mov byte ptr [r8], 10
    mov r9d, 1
    mov r10d, 10
format_loop:
    xor edx, edx
    div r10
    dec r8
    add dl, 48
    mov byte ptr [r8], dl
    inc r9
    test rax, rax
    jnz format_loop

    mov rbx, r8
    mov esi, r9d

    mov ecx, -11
    call GetStdHandle

    mov rcx, rax
    mov rdx, rbx
    mov r8d, esi
    lea r9, [rsp + 40]
    mov qword ptr [rsp + 32], 0
    call WriteFile

    xor ecx, ecx
    cmp r12, 168
    je exit_now
    mov ecx, 1
exit_now:
    call ExitProcess
main ENDP
END
