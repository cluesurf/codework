; Bare-metal AVR object with zero libc or OS runtime dependencies:
; avr-gcc -mmcu=atmega328p -ffreestanding -nostdlib -c add_mmio.s
.text
.global add_mmio
add_mmio:
    add r22, r18
    adc r23, r19
    adc r24, r20
    adc r25, r21
    ret
