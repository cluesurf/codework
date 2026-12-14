# Assemble with: gcc -x assembler-with-cpp -c source-location-macros.s
.section .rodata
here_file:
    .asciz __FILE__
here_line:
    .long __LINE__

.text
.globl log_here
log_here:
    lea here_file(%rip), %rax
    movl here_line(%rip), %edx
    ret
