OPTION CASEMAP:NONE

.const
name_ada     BYTE "Ada", 0
default_bang BYTE "!", 0
custom_mark  BYTE "?", 0

GREET MACRO name_sym:REQ, punct_sym:=<default_bang>
    lea rcx, name_sym
    lea rdx, punct_sym
    call formatGreeting
ENDM

.code
formatGreeting PROC
    mov rax, rcx
    mov r8, rdx
    ret
formatGreeting ENDP

demoGreet PROC
    sub rsp, 40
    GREET name_ada                  ; uses default "!"
    GREET name_ada, custom_mark     ; overrides with "?"
    add rsp, 40
    ret
demoGreet ENDP
END
