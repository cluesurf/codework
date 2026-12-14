.extern abs

.text
.globl test_libc_abs
test_libc_abs:
    push %rbx
    mov $-42, %edi
    call abs@PLT
    mov %eax, %ebx
    mov $17, %edi
    call abs@PLT
    add %ebx, %eax
    pop %rbx
    ret
