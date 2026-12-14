section .data
    score dq 10

section .text
update_score:
    mov qword ptr [rel score], 10   ; score = 10
    add qword ptr [rel score], 15   ; score = score + 15 (25)
    mov qword ptr [rel score], 40   ; score = 40
    mov rax, qword ptr [rel score]  ; returns 40
    ret
