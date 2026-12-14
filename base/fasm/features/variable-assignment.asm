format ELF64
public update_score

section '.data' writeable
score dq 10

section '.text' executable
update_score:
    mov qword [score], 10
    add qword [score], 15           ; score = 25
    mov qword [score], 40           ; score = 40
    mov rax, qword [score]
    ret
