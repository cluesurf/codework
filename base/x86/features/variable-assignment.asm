section .data
    score dd 10

section .text
update_score:
    add dword [score], 15
    mov dword [score], 40
    mov eax, [score]
    ret                 ; returns 40
