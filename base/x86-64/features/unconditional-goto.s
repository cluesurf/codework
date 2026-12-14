section .text
    global process

; rdi = ok1, rsi = ok2; jumps straight to shared cleanup on failure
process:
    xor eax, eax            ; status = 0
    test rdi, rdi
    jz .cleanup             ; skip remaining steps on ok1 failure
    test rsi, rsi
    jz .cleanup             ; skip remaining steps on ok2 failure
    mov eax, 1              ; both steps succeeded
.cleanup:
    ret
