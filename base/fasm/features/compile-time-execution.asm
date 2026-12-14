format ELF64
public factorial_six

FACT_6 = 1
rept 6 n:1 {
    FACT_6 = FACT_6 * n
}

section '.rodata'
fact_table dq FACT_6                ; 720 computed at assembly time

section '.text' executable
factorial_six:
    mov rax, qword [fact_table]
    ret
