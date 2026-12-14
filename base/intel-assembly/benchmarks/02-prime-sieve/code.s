.intel_syntax noprefix

.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    cmp rsi, 2
    jb .Lreturn_zero

    mov byte ptr [rdi + 0], 0
    mov byte ptr [rdi + 1], 0
    mov rcx, 2
.Lfill_loop:
    mov byte ptr [rdi + rcx], 1
    inc rcx
    cmp rcx, rsi
    jbe .Lfill_loop

    mov rcx, 2
.Louter_loop:
    mov r8, rcx
    imul r8, rcx
    cmp r8, rsi
    ja .Lcount_init
    cmp byte ptr [rdi + rcx], 0
    je .Lnext_prime
.Lmark_loop:
    mov byte ptr [rdi + r8], 0
    add r8, rcx
    cmp r8, rsi
    jbe .Lmark_loop
.Lnext_prime:
    inc rcx
    jmp .Louter_loop

.Lcount_init:
    xor eax, eax
    mov rcx, 2
.Lcount_loop:
    movzx r8d, byte ptr [rdi + rcx]
    add rax, r8
    inc rcx
    cmp rcx, rsi
    jbe .Lcount_loop
    ret

.Lreturn_zero:
    xor eax, eax
    ret
.size prime_sieve, .-prime_sieve
