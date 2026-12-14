section .data
    counter dd 5

section .text
increment_demo:
    mov eax, [counter]      ; before = 5 (postfix)
    inc dword [counter]     ; counter = 6
    inc dword [counter]     ; counter = 7 (prefix)
    mov edx, [counter]      ; after = 7
    ret
