format ELF64
use64
public add_mmio

; Standalone bare-metal object with zero libc, OS runtime, or allocator imports
section '.text' executable
add_mmio:
    lea eax, [rdi + rsi]
    ret
