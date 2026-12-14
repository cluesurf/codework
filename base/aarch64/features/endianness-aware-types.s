.text
.global store_be_port
// Stores 0x1F90 big-endian at [x0], returns byte0=0x1F (w0), byte1=0x90 (w1)
store_be_port:
    mov w2, #0x1F90
    rev16 w2, w2
    strh w2, [x0]
    ldrb w1, [x0, #1]
    ldrb w0, [x0, #0]
    ret
