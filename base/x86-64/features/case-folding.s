%idefine TotalCount qword [rel total_count_mem]

section .bss
    total_count_mem resq 1

section .text
    global count_case_folded

count_case_folded:
    mov TotalCount, 0
    inc totalcount              ; resolves to same binding (1)
    inc totalcount              ; resolves to same binding (2)
    mov rax, TOTALCOUNT         ; returns 2
    ret
