! process(%o0 = ok1, %o1 = ok2) jumps directly to cleanup
.global process
process:
    tst %o0
    be cleanup
    mov -1, %o2
    tst %o1
    be cleanup
    mov -1, %o2
    ba cleanup
    mov 0, %o2
cleanup:
    clr %o3
    retl
    mov %o2, %o0
