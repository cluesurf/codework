; Bare-metal ROM image with zero OS runtime and hardware reset vector
        .org $8000
        .export add_mmio
add_mmio:
        clc
        adc $00         ; add memory-mapped/zero-page operand
        rts
reset:
        sei
        cld
        ldx #$FF
        txs
        jmp reset
        .org $FFFC
        .word reset
