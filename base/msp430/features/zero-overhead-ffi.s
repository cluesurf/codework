; Direct machine call to C math hypot(3.0, 4.0) with zero wrapper
.extern hypot
.section .rodata
val_x: .double 3.0
val_y: .double 4.0

.section .text
.global call_hypot
call_hypot:
    mov.w #val_x, r12          ; ABI argument 1 (3.0)
    mov.w #val_y, r13          ; ABI argument 2 (4.0)
    call #hypot                ; direct native branch-and-link -> 5.0
    ret
