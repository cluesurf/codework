BITS 64
DEFAULT REL

SECTION .text
GLOBAL dot_product
dot_product:
    xor eax, eax
    test rdx, rdx
    jz .done

    xor ecx, ecx
.dot_loop:
    mov r8, qword [rdi + rcx*8]
    imul r8, qword [rsi + rcx*8]
    add rax, r8
    inc rcx
    cmp rcx, rdx
    jb .dot_loop

.done:
    ret
