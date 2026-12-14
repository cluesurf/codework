OPTION CASEMAP:NONE

.code
; sumNonZero(rcx = items ptr, edx = count) with prefetcht0 and hot fall-through.
sumNonZero PROC
    xor eax, eax
    xor r8d, r8d
sum_loop:
    cmp r8d, edx
    jge done
    prefetcht0 [rcx + r8 * 4 + 32] ; prefetch items[i + 8] into L1 cache
    mov r9d, dword ptr [rcx + r8 * 4]
    test r9d, r9d
    jz skip_zero                   ; cold forward jump (predicted not taken)
    add eax, r9d
skip_zero:
    inc r8d
    jmp sum_loop
done:
    ret
sumNonZero ENDP
END
