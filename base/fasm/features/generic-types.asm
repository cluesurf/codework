format ELF64
public call_int_first
public call_str_first

macro define_first_or_default suffix {
    first_or_default_#suffix:
        test rsi, rsi
        jz .empty
        mov rax, qword [rdi]
        ret
    .empty:
        mov rax, rdx
        ret
}

section '.rodata'
int_items   dq 10, 20
empty_strs  dq 0
none_str    db 'none', 0

section '.text' executable
define_first_or_default i64
define_first_or_default str

call_int_first:
    lea rdi, [int_items]
    mov esi, 2
    xor edx, edx
    jmp first_or_default_i64        ; returns 10

call_str_first:
    lea rdi, [empty_strs]
    xor esi, esi
    lea rdx, [none_str]
    jmp first_or_default_str        ; returns "none"
