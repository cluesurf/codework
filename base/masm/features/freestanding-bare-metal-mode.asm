; Assemble an OS-free bare-metal COFF object with zero libc or kernel imports:
;   ml64 /c /nologo freestanding-bare-metal-mode.asm
OPTION CASEMAP:NONE

PUBLIC add_mmio

.code
; Pure freestanding routine suitable for firmware or kernel linkage.
add_mmio PROC
    lea eax, [rcx + rdx]
    ret                         ; add_mmio(19, 23) -> 42
add_mmio ENDP
END
