; IA-32 distinct linear segments: ds (memory 0) and es (memory 1)
access_segmented:
    mov byte [ds:0], 0x11   ; store 0x11 at offset 0 of memory 0
    mov byte [es:0], 0x22   ; store 0x22 at offset 0 of memory 1
    movzx eax, byte [ds:0]  ; loads 0x11
    movzx edx, byte [es:0]  ; loads 0x22
    ret
