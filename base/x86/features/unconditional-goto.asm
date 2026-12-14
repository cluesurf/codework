; process(ok1 = [esp+4], ok2 = [esp+8]) jumps straight to .cleanup on error
process:
    xor eax, eax
    cmp dword [esp + 4], 0
    je .cleanup
    cmp dword [esp + 8], 0
    je .cleanup
    mov eax, 1          ; both steps succeeded
.cleanup:
    inc dword [cleaned_count]
    ret
