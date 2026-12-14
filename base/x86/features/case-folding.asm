%idefine TotalCount dword [count_slot]

section .data
    count_slot dd 0

section .text
case_fold_demo:
    MOV TotalCount, 0
    inc totalcount
    INC TOTALCOUNT
    mov eax, TOTALCOUNT     ; resolves to 2
    ret
