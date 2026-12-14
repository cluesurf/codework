! Preserve every volatile MMIO write and read with SPARC membar
.global poll_status_register
poll_status_register:
    mov 0x1, %o1
    st %o1, [%o0]
    membar #StoreStore | #StoreLoad
    mov 0x2, %o1
    st %o1, [%o0]
    membar #StoreStore | #StoreLoad
    ld [%o0], %o2
    membar #LoadLoad
    ld [%o0], %o3
    retl
    add %o2, %o3, %o0
