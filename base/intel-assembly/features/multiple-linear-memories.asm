; Isolated linear address spaces via x86 segment bases (fs: and gs:)
access_isolated_memories:
    mov byte ptr fs:[0], 0x11       ; store 0x11 at offset 0 of memory 0 (fs)
    mov byte ptr gs:[0], 0x22       ; store 0x22 at offset 0 of memory 1 (gs)
    movzx eax, byte ptr fs:[0]      ; load from memory 0 => 0x11
    movzx edx, byte ptr gs:[0]      ; load from memory 1 => 0x22
    ret
