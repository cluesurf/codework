; System V i386 stable ABI: Color { u8 red, u8 green, u8 blue }
section .text
    global luminance
luminance:
    movzx eax, byte [esp + 4] ; red
    movzx ecx, byte [esp + 5] ; green
    movzx edx, byte [esp + 6] ; blue
    add eax, ecx
    add eax, edx
    mov ecx, 3
    xor edx, edx
    div ecx                   ; (128+128+128)/3 == 128
    ret
