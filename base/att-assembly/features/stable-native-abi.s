.section .text
.globl luminance
.type luminance, @function
# Stable System V AMD64 ABI: Color{r,g,b} packed in low 24 bits of %edi
luminance:
    movzbl %dil, %eax           # red
    movl %edi, %ecx
    shrl $8, %ecx
    andl $0xFF, %ecx            # green
    addl %ecx, %eax
    movl %edi, %edx
    shrl $16, %edx
    andl $0xFF, %edx            # blue
    addl %edx, %eax
    xorl %edx, %edx
    movl $3, %ecx
    divl %ecx                   # (128 + 128 + 128) / 3 == 128
    ret
