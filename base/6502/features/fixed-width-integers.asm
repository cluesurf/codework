; Fixed-width 1-byte, 2-byte, and 8-byte little-endian storage
small:
        .byte 127                       ; Int8 (1 byte)
port:
        .word 65535                     ; UInt16 (2 bytes)
counter:
        .byte $00,$10,$A5,$D4,$E8,$00,$00,$00 ; Int64 1000000000000 (8 bytes)
byte_sizes:
        .byte 1, 2, 8
