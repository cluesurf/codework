.code
prime_sieve PROC
    cmp rdx, 2
    jb return_zero

    mov byte ptr [rcx], 0
    mov byte ptr [rcx + 1], 0
    mov r8, 2
fill_loop:
    mov byte ptr [rcx + r8], 1
    inc r8
    cmp r8, rdx
    jbe fill_loop

    mov r8, 2
outer_loop:
    mov r9, r8
    imul r9, r8
    cmp r9, rdx
    ja count_init
    cmp byte ptr [rcx + r8], 0
    je next_prime
mark_loop:
    mov byte ptr [rcx + r9], 0
    add r9, r8
    cmp r9, rdx
    jbe mark_loop
next_prime:
    inc r8
    jmp outer_loop

count_init:
    xor eax, eax
    mov r8, 2
count_loop:
    movzx r9d, byte ptr [rcx + r8]
    add rax, r9
    inc r8
    cmp r8, rdx
    jbe count_loop
    ret

return_zero:
    xor eax, eax
    ret
prime_sieve ENDP
