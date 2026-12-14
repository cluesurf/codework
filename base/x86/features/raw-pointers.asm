modify_via_pointer:
    sub esp, 4
    mov dword [esp], 10 ; count = 10
    lea edx, [esp]      ; ptr = &count
    mov dword [edx], 25 ; *ptr = 25
    mov eax, [esp]      ; read back 25
    add esp, 4
    ret
