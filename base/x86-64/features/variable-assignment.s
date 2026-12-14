section .data
    score dq 10

section .text
    global update_score

update_score:
    mov qword [rel score], 10
    add qword [rel score], 15   ; score = 25
    mov qword [rel score], 40   ; score = 40
    mov rax, [rel score]
    ret
