format ELF64
public get_expr_pair

macro show_expr text_sym, val_sym, expr {
    text_sym:
    local need_space
    need_space = 0
    irps tok, expr \{
        if need_space
            db ' '
        end if
        db \`tok
        need_space = 1
    \}
    db 0
    val_sym dq expr
}

section '.rodata'
show_expr expr_text, expr_val, 2 + 3

section '.text' executable
get_expr_pair:
    lea rax, [expr_text]            ; "2 + 3"
    mov rdx, qword [expr_val]       ; 5
    ret
