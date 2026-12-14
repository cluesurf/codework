%defstr CURRENT_LINE __LINE__

section .rodata
location_str: db __FILE__, ":", CURRENT_LINE, 0

section .text
global log_here
log_here:
    lea rax, [rel location_str]
    ret
