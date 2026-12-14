struc Color
    .red:   resb 1
    .green: resb 1
    .blue:  resb 1
endstruc

section .text
global luminance
luminance:
    movzx eax, byte [rdi + Color.red]
    movzx edx, byte [rdi + Color.green]
    add eax, edx
    movzx edx, byte [rdi + Color.blue]
    add eax, edx
    xor edx, edx
    mov ecx, 3
    div ecx
    ret
