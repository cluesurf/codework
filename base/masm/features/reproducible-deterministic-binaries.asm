; Build bit-for-bit reproducible binaries across directories and timestamps:
;   ml64 /c /Brepro /nologo reproducible-deterministic-binaries.asm
;   link /BREPRO /INCREMENTAL:NO /DEBUG:NONE /SUBSYSTEM:CONSOLE /ENTRY:main reproducible-deterministic-binaries.obj kernel32.lib
OPTION CASEMAP:NONE

EXTERN GetStdHandle:PROC
EXTERN WriteFile:PROC
EXTERN ExitProcess:PROC

.const
hello_msg BYTE "Hello, Ada!", 0Ah
hello_len EQU ($ - hello_msg)

.code
main PROC
    sub rsp, 56
    mov ecx, -11
    call GetStdHandle
    mov rcx, rax
    lea rdx, hello_msg
    mov r8d, hello_len
    lea r9, [rsp + 40]
    mov qword ptr [rsp + 32], 0
    call WriteFile
    xor ecx, ecx
    call ExitProcess
main ENDP
END
