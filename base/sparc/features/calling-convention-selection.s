! SPARC C ABI: caller passes args in %o0, %o1; callee receives %i0, %i1
.global add_integers
.type add_integers, #function
add_integers:
    save %sp, -96, %sp
    add %i0, %i1, %i0
    ret
    restore

.global call_c_abi_example
call_c_abi_example:
    save %sp, -96, %sp
    mov 19, %o0
    call add_integers
    mov 23, %o1
    ret
    restore %o0, 0, %o0
