# Stable s390x ELF ABI: Color { uint8_t red, green, blue } passed via pointer in %r2
.section .text
.globl luminance
.type luminance, @function
luminance:
    llgc %r3, 0(%r2)     # red
    llgc %r4, 1(%r2)     # green
    llgc %r5, 2(%r2)     # blue
    agr %r3, %r4
    agr %r3, %r5
    lghi %r2, 0
    lghi %r0, 3
    dsgr %r2, %r0        # (red + green + blue) / 3 -> 128 for (128,128,128)
    lgr %r2, %r3
    br %r14
