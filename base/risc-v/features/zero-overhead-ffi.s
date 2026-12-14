.section .rodata
val_x: .double 3.0
val_y: .double 4.0

.section .text
.extern hypot
.globl call_hypot
call_hypot:
    la t0, val_x
    fld fa0, 0(t0)
    la t1, val_y
    fld fa1, 0(t1)
    tail hypot            # direct zero-overhead tail call -> 5.0
