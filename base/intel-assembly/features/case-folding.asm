; Intel/MASM syntax folds instruction mnemonics and symbols by default
.data
    TotalCount qword 0

.code
bump_count:
    inc qword ptr [totalcount]      ; first increment (1)
    INC QWORD PTR [totalcount]      ; second increment (2)
    mov rax, qword ptr [TOTALCOUNT] ; returns 2
    ret
