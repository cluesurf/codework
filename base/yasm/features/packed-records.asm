BITS 64
struc Header
    .tag: resb 1
    .pad: resb 3
    .id:  resd 1
endstruc

struc PackedHeader
    .tag: resb 1
    .id:  resd 1
endstruc

section .text
global compare_sizes
compare_sizes:
    mov eax, Header_size
    mov edx, PackedHeader_size
    ret
