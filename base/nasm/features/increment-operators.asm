section .data
counter: dq 5

section .text
global test_increment
test_increment:
    mov rax, [rel counter]
    inc qword [rel counter]
    inc qword [rel counter]
    mov rdx, [rel counter]
    mov rcx, [rel counter]
    ret
