.text
.globl process
process:
    xor %eax, %eax
    test %rdi, %rdi
    jz .Lcleanup
    test %rsi, %rsi
    jz .Lcleanup
    mov $1, %eax
.Lcleanup:
    or $0x100, %eax
    ret
