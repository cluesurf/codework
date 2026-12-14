format ELF64
public luminance

virtual at 0
    Color.red   db ?
    Color.green db ?
    Color.blue  db ?
    sizeof.Color = $
end virtual

section '.text' executable
; Stable System V AMD64 ABI: 3-byte Color struct passed packed in edi
luminance:
    movzx eax, dil                  ; red
    mov ecx, edi
    shr ecx, 8
    movzx edx, cl                   ; green
    add eax, edx
    shr ecx, 8
    movzx edx, cl                   ; blue
    add eax, edx
    xor edx, edx
    mov ecx, 3
    div ecx                         ; returns 128 for Color(128, 128, 128)
    ret
