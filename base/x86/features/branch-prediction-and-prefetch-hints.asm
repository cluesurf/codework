; sum_non_zero(esi = items, ecx = count) -> eax
sum_non_zero:
    xor eax, eax
    xor ebx, ebx
.loop:
    cmp ebx, ecx
    jge .done
    prefetcht0 [esi + ebx * 4 + 32]
    mov edx, [esi + ebx * 4]
    test edx, edx
    jz .skip                ; hot path falls through when item != 0
    add eax, edx
.skip:
    inc ebx
    jmp .loop
.done:
    ret
