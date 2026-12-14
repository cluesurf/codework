; Counted loop i = 1..5 accumulating sum of squares => 55
sum_squares:
    xor rax, rax                    ; sum = 0
    mov rcx, 1                      ; i = 1
.loop:
    mov rdx, rcx
    imul rdx, rcx                   ; i * i
    add rax, rdx
    inc rcx
    cmp rcx, 5
    jle .loop
    ret                             ; returns 55
