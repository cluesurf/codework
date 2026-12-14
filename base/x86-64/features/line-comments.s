section .text
    global doubleValue

; Doubles the 64-bit integer argument passed in rdi
doubleValue:
    lea rax, [rdi + rdi]    ; multiply n by 2 into return register
    ret                     ; return 2 * n to caller
