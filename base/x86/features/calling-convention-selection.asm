section .text
    global add_integers_cdecl
    global add_integers_stdcall

; cdecl: caller cleans stack
add_integers_cdecl:
    mov eax, [esp + 4]
    add eax, [esp + 8]
    ret

; stdcall: callee cleans 8 bytes of arguments
add_integers_stdcall:
    mov eax, [esp + 4]
    add eax, [esp + 8]
    ret 8
