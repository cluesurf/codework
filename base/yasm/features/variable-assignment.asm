BITS 64
section .data
score: dq 10

section .text
global update_score
update_score:
    add qword [rel score], 15
    mov qword [rel score], 40
    mov rax, [rel score]
    ret
