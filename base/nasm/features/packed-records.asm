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
global header_sizes
header_sizes:
    mov rax, Header_size
    mov rdx, PackedHeader_size
    ret
