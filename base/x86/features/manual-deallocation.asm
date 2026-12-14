extern malloc, free
section .text
sum_and_free:
    push 16
    call malloc
    add esp, 4
    mov esi, eax            ; heap pointer
    mov dword [esi], 5
    mov dword [esi + 4], 10
    mov dword [esi + 8], 15
    mov dword [esi + 12], 20
    mov ebx, [esi]
    add ebx, [esi + 4]
    add ebx, [esi + 8]
    add ebx, [esi + 12]     ; sum == 50
    push esi
    call free
    add esp, 4
    xor esi, esi            ; null pointer
    mov eax, ebx
    ret
