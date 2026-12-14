# process(r3 = ok1, r4 = ok2) jumps directly to shared cleanup
.globl process
process:
    li 5, -1
    cmpwi 3, 0
    beq cleanup
    cmpwi 4, 0
    beq cleanup
    li 5, 0
    b cleanup
cleanup:
    li 6, 0
    mr 3, 5
    blr
