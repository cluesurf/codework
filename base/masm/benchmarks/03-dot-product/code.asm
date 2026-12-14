.code
dot_product PROC
    xor eax, eax
    test r8, r8
    jz done

    xor r9d, r9d
dot_loop:
    mov r10, qword ptr [rcx + r9*8]
    imul r10, qword ptr [rdx + r9*8]
    add rax, r10
    inc r9
    cmp r9, r8
    jb dot_loop

done:
    ret
dot_product ENDP
