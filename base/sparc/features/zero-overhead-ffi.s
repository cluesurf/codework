.section ".rodata"
.align 8
val_a: .double 3.0
val_b: .double 4.0

.section ".text"
.extern hypot
.global call_c_hypot
call_c_hypot:
    save %sp, -96, %sp
    sethi %hi(val_a), %l0; ldd [%l0 + %lo(val_a)], %f0
    sethi %hi(val_b), %l1; ldd [%l1 + %lo(val_b)], %f2
    call hypot
    nop
    ret
    restore
