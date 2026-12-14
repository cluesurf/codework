MAX_RETRIES equ 3

section .text
total_attempts:
    mov eax, [esp + 4]  ; extra
    add eax, MAX_RETRIES
    ret                 ; total_attempts(2) == 5
