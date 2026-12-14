.extern hypot
.rodata
.balign 8
val_a: .double 3.0
val_b: .double 4.0
.text
.global call_hypot_direct
// Direct tail-call into libc hypot(3.0, 4.0) -> 5.0 in d0
call_hypot_direct:
    adr x0, val_a
    ldr d0, [x0]
    adr x1, val_b
    ldr d1, [x1]
    b hypot
