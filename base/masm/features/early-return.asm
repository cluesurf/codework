OPTION CASEMAP:NONE

.code
; first_even(rcx = nums ptr, edx = count) -> first even element or -1
first_even PROC
    xor r8d, r8d
scan_loop:
    cmp r8d, edx
    jge not_found
    mov eax, dword ptr [rcx + r8 * 4]
    test eax, 1
    jz found_even               ; exit immediately on first even value
    inc r8d
    jmp scan_loop
found_even:
    ret
not_found:
    mov eax, -1
    ret
first_even ENDP
END
