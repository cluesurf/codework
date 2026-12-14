; Modified Harvard architecture: isolated Flash (progmem) and SRAM spaces
.section .progmem.data, "a", @progbits
codeData:
    .byte 0x11

.data
scratchData:
    .byte 0x22

.text
.global load_both_spaces
load_both_spaces:
    ldi r30, lo8(codeData)
    ldi r31, hi8(codeData)
    lpm r24, Z          ; load 0x11 from Flash memory space
    ldi r26, lo8(scratchData)
    ldi r27, hi8(scratchData)
    ld  r22, X          ; load 0x22 from SRAM memory space
    ret
