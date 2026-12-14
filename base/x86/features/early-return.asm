; first_even(esi = nums, ecx = count) -> eax
first_even:
    test ecx, ecx
    jz .not_found
.next:
    mov eax, [esi]
    test eax, 1
    jz .done            ; early return on first even
    add esi, 4
    loop .next
.not_found:
    mov eax, -1
.done:
    ret
