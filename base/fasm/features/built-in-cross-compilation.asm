; FASM emits Linux ELF64 or Windows PE64 directly from one host with zero external sysroot
if defined TARGET_WIN64
    format PE64 console
    entry start
    section '.text' code readable executable
    start:
        xor eax, eax
        ret
    section '.rdata' data readable
    msg db 'Hello, Ada!', 13, 10, 0
else
    format ELF64 executable 3
    entry start
    segment readable executable
    start:
        mov eax, 1                  ; sys_write
        mov edi, 1
        lea rsi, [msg]
        mov edx, msg_len
        syscall
        mov eax, 60                 ; sys_exit(0)
        xor edi, edi
        syscall
    segment readable
    msg     db 'Hello, Ada!', 10
    msg_len = $ - msg
end if
