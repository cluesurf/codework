; rdi = ok1, rsi = ok2 -> returns status after single cleanup
section .data
    cleaned_flag dd 0

section .text
process:
    xor eax, eax            ; status = 0 (failed)
    test rdi, rdi
    jz .cleanup             ; skip step 2 on first failure
    test rsi, rsi
    jz .cleanup             ; jump straight to shared cleanup
    mov eax, 1              ; both steps succeeded
    jmp .cleanup
.cleanup:
    mov dword ptr [rel cleaned_flag], 1
    ret
