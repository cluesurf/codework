format ELF64
public bump_hits

macro declare_counter name {
    counter_#name dq 0
}

section '.data' writeable
declare_counter hits

section '.text' executable
bump_hits:
    inc qword [counter_hits]
    mov rax, qword [counter_hits]   ; returns 1
    ret
