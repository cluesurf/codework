.set noreorder
.section .rodata
val_x: .double 3.0
val_y: .double 4.0

.section .text
.extern hypot
.globl call_hypot
call_hypot:
    la $t0, val_x
    ldc1 $f12, 0($t0)      # O32 double arg 0 = 3.0
    ldc1 $f14, 8($t0)      # O32 double arg 1 = 4.0
    j hypot                # direct zero-overhead call -> 5.0
    nop
