format ELF64
public counter_increments

section '.data' writeable
counter dq 5

section '.text' executable
counter_increments:
    mov qword [counter], 5
    mov rax, qword [counter]        ; before = counter++ (5)
    inc qword [counter]             ; counter becomes 6
    inc qword [counter]             ; ++counter becomes 7
    mov rcx, qword [counter]        ; after = 7
    mov rdx, qword [counter]        ; final counter = 7
    ret
