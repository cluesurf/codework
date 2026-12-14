; FASM is written in FASM: stage1 assembles stage2, stage2 assembles stage3 to a fixpoint
format ELF64
public compare_bootstrap_stages

section '.text' executable
; rdi = stage2_bytes, rsi = stage3_bytes, rdx = byte_len -> 1 when byte-identical
compare_bootstrap_stages:
    mov rcx, rdx
    repe cmpsb
    sete al
    movzx eax, al
    ret
