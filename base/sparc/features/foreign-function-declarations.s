.extern abs
.global call_libc_abs
call_libc_abs:
    save %sp, -96, %sp
    call abs
    mov -42, %o0
    mov %o0, %i0
    call abs
    mov 17, %o0
    mov %o0, %i1
    ret
    restore
