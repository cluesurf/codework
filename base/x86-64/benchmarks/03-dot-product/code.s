.intel_syntax noprefix

.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    xor eax, eax
    test rdx, rdx
    jz .Ldone

    xor ecx, ecx
.Ldot_loop:
    mov r8, qword ptr [rdi + rcx*8]
    imul r8, qword ptr [rsi + rcx*8]
    add rax, r8
    inc rcx
    cmp rcx, rdx
    jb .Ldot_loop

.Ldone:
    ret
.size dot_product, .-dot_product
