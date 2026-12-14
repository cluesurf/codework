format ELF64
public compare_header_sizes

virtual at 0
    Header.tag db ?
    align 4
    Header.id  dd ?
    sizeof.Header = $
end virtual

virtual at 0
    PackedHeader.tag db ?
    PackedHeader.id  dd ?
    sizeof.PackedHeader = $
end virtual

section '.text' executable
compare_header_sizes:
    mov eax, sizeof.Header          ; 8 bytes (padded)
    mov edx, sizeof.PackedHeader    ; 5 bytes (packed)
    ret
