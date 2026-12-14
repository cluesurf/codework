BITS 64
section .text
global touch_status_register
touch_status_register:
    mov dword [rdi], 0x1
    mov dword [rdi], 0x2
    mov eax, dword [rdi]
    mov edx, dword [rdi]
    add eax, edx
    ret
