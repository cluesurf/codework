format ELF64
public log_here

macro capture_location sym_file, sym_line {
    sym_file db __file__, 0
    sym_line dd __line__
}

section '.rodata'
capture_location here_file, here_line

section '.text' executable
log_here:
    lea rax, [here_file]            ; pointer to current source filename
    mov edx, dword [here_line]      ; current source line number
    ret
