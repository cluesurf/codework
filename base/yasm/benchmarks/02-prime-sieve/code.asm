BITS 64
DEFAULT REL

SECTION .text
GLOBAL prime_sieve
prime_sieve:
    cmp rsi, 2
    jb .return_zero

    mov byte [rdi], 0
    mov byte [rdi + 1], 0
    mov rcx, 2
.fill_loop:
    mov byte [rdi + rcx], 1
    inc rcx
    cmp rcx, rsi
    jbe .fill_loop

    mov rcx, 2
.outer_loop:
    mov r8, rcx
    imul r8, rcx
    cmp r8, rsi
    ja .count_init
    cmp byte [rdi + rcx], 0
    je .next_prime
.mark_loop:
    mov byte [rdi + r8], 0
    add r8, rcx
    cmp r8, rsi
    jbe .mark_loop
.next_prime:
    inc rcx
    jmp .outer_loop

.count_init:
    xor eax, eax
    mov rcx, 2
.count_loop:
    movzx r8d, byte [rdi + rcx]
    add rax, r8
    inc rcx
    cmp rcx, rsi
    jbe .count_loop
    ret

.return_zero:
    xor eax, eax
    ret
